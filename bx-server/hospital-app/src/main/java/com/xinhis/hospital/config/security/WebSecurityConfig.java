package com.xinhis.hospital.config.security;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpMethod;
import org.springframework.security.config.annotation.authentication.builders.AuthenticationManagerBuilder;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.builders.WebSecurity;
import org.springframework.security.config.annotation.web.configuration.WebSecurityConfigurerAdapter;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.crypto.password.NoOpPasswordEncoder;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;
import org.springframework.security.web.util.matcher.AnyRequestMatcher;

@Configuration
public class WebSecurityConfig extends WebSecurityConfigurerAdapter {
    /** 登录认证接口，由 Spring Security formLogin 接管。 */
    public static final String SIGNIN_URL = "/api/user/sign_in";

    /** 登出接口，由 Spring Security logout 接管。 */
    public static final String SIGNOUT_URL = "/api/user/sign_out";

    @Autowired
    private AjaxAuthenticationEntryPoint authenticationEntryPoint;

    @Autowired
    private AjaxAuthenticationSuccessHandler authenticationSuccessHandler;

    @Autowired
    private AjaxAuthenticationFailureHandler authenticationFailureHandler;

    @Autowired
    private AjaxLogoutSuccessHandler logoutSuccessHandler;

    @Autowired
    private AjaxAccessDeniedHandler accessDeniedHandler;

    @Autowired
    private UserDetailsServiceImpl userDetailsServiceImpl;

    @Autowired
    private JwtAuthenticationTokenFilter jwtAuthenticationTokenFilter;

    @Override // org.springframework.security.config.annotation.web.configuration.WebSecurityConfigurerAdapter
    protected void configure(AuthenticationManagerBuilder auth) throws Exception {
        // 登录认证统一委托 UserDetailsServiceImpl，密码比对沿用第三方登录类型的 noop 口令。
        auth.userDetailsService(this.userDetailsServiceImpl).passwordEncoder(NoOpPasswordEncoder.getInstance());
    }

    @Override
    // org.springframework.security.config.annotation.web.configuration.WebSecurityConfigurerAdapter, org.springframework.security.config.annotation.SecurityConfigurer
    public void configure(WebSecurity web) throws Exception {
        super.configure(web);
        // 静态资源、支付回调、HIS回调和公开查询接口跳过 Spring Security 过滤链。
        web.ignoring().antMatchers("/api/deepseek/**",
                        "/api/pay_record/refund_wx_callback/**",
                        "/api/home/weapp_config",
                        "/api/home/MP_verify_fmBMUg5J85C33sFZ.txt",
                        "/api/pay_record/payment_wx_callback",
                        "/api/home/h5_mp_sign_url",
                        "/api/home/h5_mp_sign_callback",
                        "/register",
                        "/outpatient",
                        "/wxservice/portal",
                        "/his/toHis/refund/outpatient",
                        "/api/pay_record/paymentAlipayCallback",
                        "/api/message/template/send",
                        "/api/department/list",
                        "/api/doctor/list",
                        "/api/doctor/detail_more",
                        "/api/register_record/pre",
                        "/api/pay_record/payment_cancel",
                        "/api/home/data",
                        "/api/register_record/pre",
                        "/api/alipay/refreshAliToken",
                        "/api/register_record/getPayOrderDetail",
                        "/api/test",
                        "/api/patient/detailNotDesensitized")
                .antMatchers(HttpMethod.GET, "/*.html", "/**/*.html", "/**/*.css", "/**/*.js");
    }

    @Override // org.springframework.security.config.annotation.web.configuration.WebSecurityConfigurerAdapter
    protected void configure(HttpSecurity http) throws Exception {
        // APP 接口使用 JWT 无状态认证，不创建服务端 Session。
        http.csrf().disable().userDetailsService((UserDetailsService) this.userDetailsServiceImpl).sessionManagement().sessionCreationPolicy(SessionCreationPolicy.STATELESS).and().authorizeRequests().antMatchers("/image/**").authenticated().anyRequest().fullyAuthenticated().and().formLogin().loginProcessingUrl(SIGNIN_URL).successHandler(this.authenticationSuccessHandler).failureHandler(this.authenticationFailureHandler).permitAll().and().logout().logoutUrl(SIGNOUT_URL).invalidateHttpSession(true).logoutSuccessHandler(this.logoutSuccessHandler);
        // 未登录、无权限等异常统一输出 JSON，避免返回默认 HTML 页面。
        http.exceptionHandling().defaultAuthenticationEntryPointFor(this.authenticationEntryPoint, AnyRequestMatcher.INSTANCE).accessDeniedHandler(this.accessDeniedHandler);
        // JWT 过滤器放在用户名密码认证过滤器之前，优先恢复请求上下文。
        http.addFilterBefore(this.jwtAuthenticationTokenFilter, UsernamePasswordAuthenticationFilter.class);
    }
}
