package com.portfolio.ootd_shop.support;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import static org.assertj.core.api.Assertions.assertThat;

class TestDatabaseTest extends IntegrationTest {

    @Test
    @DisplayName("S-T1 테스트는 테스트 전용 스키마에 연결된다")
    void connectsToTestSchema() {
        String schema = jdbcTemplate.queryForObject("SELECT DATABASE()", String.class);

        assertThat(schema).isEqualTo("ootd_shop_test");
    }
}