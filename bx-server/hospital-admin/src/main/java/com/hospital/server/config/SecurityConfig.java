package com.hospital.server.config;

import lombok.RequiredArgsConstructor;
import com.hospital.server.filter.JwtAuthenticationTokenFilter;
import com.hospital.server.handler.AuthenticationEntryPointImpl;
import com.hospital.server.handler.LogoutSuccessHandlerImpl;
import com.hospital.server.service.UserDetailsServiceImpl;
import org.springframework.context.annotation.Bean;
import org.springframework.http.HttpMethod;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.config.annotation.authentication.builders.AuthenticationManagerBuilder;
import org.springframework.security.config.annotation.method.configuration.EnableGlobalMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.WebSecurityConfigurerAdapter;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;
import org.springframework.security.web.authentication.ui.DefaultLoginPageGeneratingFilter;

import javax.servlet.Filter;

/**
 * 后台管理端 Spring Security 配置。
 *
 * <p>负责配置 JWT 无状态认证、放行接口、未登录处理、退出登录处理以及密码加密器。</p>
 */
@EnableGlobalMethodSecurity(prePostEnabled = true, securedEnabled = true)
@RequiredArgsConstructor
public class SecurityConfig extends WebSecurityConfigurerAdapter {

    private final UserDetailsServiceImpl userDetailsService;

    private final AuthenticationEntryPointImpl unauthorizedHandler;

    private final LogoutSuccessHandlerImpl logoutSuccessHandler;

    private final JwtAuthenticationTokenFilter authenticationTokenFilter;

    /**
     * 暴露认证管理器 Bean，供登录认证流程注入使用。
     */
    @Override // org.springframework.security.config.annotation.web.configuration.WebSecurityConfigurerAdapter
    @Bean
    public AuthenticationManager authenticationManagerBean() throws Exception {
        return super.authenticationManagerBean();
    }

    /**
     * 配置后台接口安全策略：关闭 CSRF、启用无状态会话、放行登录/验证码/静态资源等接口，
     * 其余请求必须通过 JWT 认证。
     */
    @Override // org.springframework.security.config.annotation.web.configuration.WebSecurityConfigurerAdapter
    protected void configure(HttpSecurity httpSecurity) throws Exception {
        httpSecurity.csrf().disable().sessionManagement().sessionCreationPolicy(SessionCreationPolicy.STATELESS).and().exceptionHandling().authenticationEntryPoint(this.unauthorizedHandler).and().authorizeRequests().antMatchers(DefaultLoginPageGeneratingFilter.DEFAULT_LOGIN_PAGE_URL, "/randomCaptchaCode", "/captchaImage", "/common/upload", "/his/toHis/schedule/dept/doctors", "/his/toHis/schedule/list/today").permitAll().antMatchers(HttpMethod.GET, "/*.html", "/**/*.html", "/**/*.css", "/**/*.js", "/image/**").permitAll().antMatchers("/actuator").anonymous().antMatchers("/actuator/**").anonymous().anyRequest().authenticated().and().headers().frameOptions().disable();
        httpSecurity.logout().logoutUrl("/logout").logoutSuccessHandler(this.logoutSuccessHandler);
        httpSecurity.addFilterBefore(this.authenticationTokenFilter, UsernamePasswordAuthenticationFilter.class);
    }

    /**
     * 密码加密器，用户登录认证时用于校验 BCrypt 加密后的密码。
     */
    @Bean
    public BCryptPasswordEncoder bCryptPasswordEncoder() {
        return new BCryptPasswordEncoder();
    }

    /**
     * 指定后台用户详情服务和密码加密器，完成认证提供者配置。
     */
    @Override // org.springframework.security.config.annotation.web.configuration.WebSecurityConfigurerAdapter
    protected void configure(AuthenticationManagerBuilder auth) throws Exception {
        auth.userDetailsService(this.userDetailsService).passwordEncoder(bCryptPasswordEncoder());
    }
}
