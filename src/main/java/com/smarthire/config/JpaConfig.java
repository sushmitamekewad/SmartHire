package com.smarthire.config;

import java.util.Properties;

import javax.sql.DataSource;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.orm.jpa.JpaTransactionManager;
import org.springframework.orm.jpa.LocalContainerEntityManagerFactoryBean;
import org.springframework.jdbc.datasource.DriverManagerDataSource;
import org.springframework.orm.jpa.vendor.HibernateJpaVendorAdapter;
import org.springframework.transaction.annotation.EnableTransactionManagement;

@Configuration
@EnableTransactionManagement
public class JpaConfig {

    @Bean
    public DataSource dataSource() {

        DriverManagerDataSource dataSource =
                new DriverManagerDataSource();

        dataSource.setDriverClassName(
                "com.mysql.cj.jdbc.Driver");

        dataSource.setUrl(
                "jdbc:mysql://localhost:3306/smarthire_db");

        dataSource.setUsername("root");

        dataSource.setPassword("Sush9075@");

        return dataSource;
    }

    @Bean
    public LocalContainerEntityManagerFactoryBean
    entityManagerFactory() {

        LocalContainerEntityManagerFactoryBean factory =
                new LocalContainerEntityManagerFactoryBean();

        factory.setDataSource(dataSource());

        factory.setPackagesToScan(
                "com.smarthire.entity");

        factory.setJpaVendorAdapter(
                new HibernateJpaVendorAdapter());

        Properties properties = new Properties();

        properties.put(
                "hibernate.hbm2ddl.auto", "update");

        properties.put(
                "hibernate.show_sql", "true");

        properties.put(
                "hibernate.format_sql", "true");

        properties.put(
                "hibernate.dialect",
                "org.hibernate.dialect.MySQLDialect");

        factory.setJpaProperties(properties);

        return factory;
    }

    @Bean
    public JpaTransactionManager transactionManager() {

        JpaTransactionManager transactionManager =
                new JpaTransactionManager();

        transactionManager.setEntityManagerFactory(
                entityManagerFactory().getObject());

        return transactionManager;
    }
}
