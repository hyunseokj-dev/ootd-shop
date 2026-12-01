package com.portfolio.ootd_shop.support;

import org.springframework.jdbc.core.ConnectionCallback;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;

import java.sql.Statement;
import java.util.List;

@Component
public class DatabaseCleaner {

    private static final List<String> TABLES = List.of(
            "order_item", "orders", "cart_item", "stock", "product_option",
            "product", "category", "brand", "member");

    private final JdbcTemplate jdbcTemplate;

    public DatabaseCleaner(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public void clean() {
        jdbcTemplate.execute((ConnectionCallback<Void>) connection -> {
            String schema = connection.getCatalog();
            // 설정이 잘못돼 개발 DB에 붙어도 데이터를 지우지 않게 하는 두 번째 잠금.
            if (schema == null || !schema.endsWith("_test")) {
                throw new IllegalStateException("테스트 전용 스키마가 아니라서 지우지 않는다: " + schema);
            }
            try (Statement statement = connection.createStatement()) {
                // FOREIGN_KEY_CHECKS는 커넥션(세션) 단위라 같은 커넥션에서 끄고, finally에서 반드시 다시 켠다.
                statement.execute("SET FOREIGN_KEY_CHECKS = 0");
                try {
                    for (String table : TABLES) {
                        statement.execute("TRUNCATE TABLE " + table);
                    }
                } finally {
                    statement.execute("SET FOREIGN_KEY_CHECKS = 1");
                }
            }
            return null;
        });
    }
}