package com.xinhis.hospital.utils;

import cn.hutool.core.lang.Validator;
import org.springframework.aop.framework.AopContext;
import org.springframework.beans.BeansException;
import org.springframework.beans.factory.NoSuchBeanDefinitionException;
import org.springframework.beans.factory.config.BeanFactoryPostProcessor;
import org.springframework.beans.factory.config.ConfigurableListableBeanFactory;
import org.springframework.context.ApplicationContext;
import org.springframework.context.ApplicationContextAware;
import org.springframework.stereotype.Component;

/**
 * Spring 容器访问工具，仅提供 Bean 与环境信息读取。
 */
@Component
public final class SpringUtils implements BeanFactoryPostProcessor, ApplicationContextAware {
    private static ConfigurableListableBeanFactory beanFactory;
    private static ApplicationContext applicationContext;

    /** 按名称获取 Bean。 */
    public static <T> T getBean(String str) throws BeansException {
        return (T) beanFactory.getBean(str);
    }

    /** 按类型获取 Bean。 */
    public static <T> T getBean(Class<T> cls) throws BeansException {
        return beanFactory.getBean(cls);
    }

    public static boolean containsBean(String name) {
        return beanFactory.containsBean(name);
    }

    public static boolean isSingleton(String name) throws NoSuchBeanDefinitionException {
        return beanFactory.isSingleton(name);
    }

    public static Class<?> getType(String name) throws NoSuchBeanDefinitionException {
        return beanFactory.getType(name);
    }

    public static String[] getAliases(String name) throws NoSuchBeanDefinitionException {
        return beanFactory.getAliases(name);
    }

    /** 获取当前 AOP 代理。 */
    public static <T> T getAopProxy(T t) {
        return (T) AopContext.currentProxy();
    }

    /** 获取当前激活的 profile 列表。 */
    public static String[] getActiveProfiles() {
        return applicationContext.getEnvironment().getActiveProfiles();
    }

    /** 获取第一个激活的 profile。 */
    public static String getActiveProfile() {
        String[] activeProfiles = getActiveProfiles();
        if (Validator.isNotEmpty(activeProfiles)) {
            return activeProfiles[0];
        }
        return null;
    }

    @Override // org.springframework.beans.factory.config.BeanFactoryPostProcessor
    public void postProcessBeanFactory(ConfigurableListableBeanFactory beanFactory2) throws BeansException {
        beanFactory = beanFactory2;
    }

    @Override // org.springframework.context.ApplicationContextAware
    public void setApplicationContext(ApplicationContext applicationContext2) throws BeansException {
        applicationContext = applicationContext2;
    }
}
