# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Simić’s Conjectures 1 and 2 on iterated moment minor inequalities

## Original statement

    Let $I\subseteq\mathbb R$ be an interval and let $X$ be a positive random variable with finite mean $m=\mathbb E[X]$. Assume $X^s$ is integrable for every $s\in I$, with $\log X$ integrable when $0\in I$ and $X\log X$ integrable when $1\in I$. For $s\in I$, define the normalized moment gap by
    
    $$
    \lambda_s =
    \begin{cases}
    \log m-\mathbb E[\log X], & s=0,\\
    \mathbb E[X\log X]-m\log m, & s=1,\\
    \dfrac{\mathbb E[X^s]-m^s}{s(s-1)}, & s\notin\{0,1\}.
    \end{cases}
    $$
    
    For $s,t\in I$, set
    
    $$\xi(s,t)=\lambda_s\lambda_t-\lambda_{(s+t)/2}^{\,2}.$$
    
    For $r,s,u,v\in I$, abbreviate the difference of midpoint terms by $B$ and define $\varphi$ by
    
    $$
    \begin{aligned}
    B(r,s;u,v)&=\xi\!\left(\tfrac{r+u}{2},\tfrac{s+v}{2}\right)
                -\xi\!\left(\tfrac{r+v}{2},\tfrac{s+u}{2}\right),\\
    \varphi(r,s;u,v)&=\xi(r,s)\xi(u,v)-B(r,s;u,v)^2.
    \end{aligned}
    $$
    
    **Conjecture 1.** Does the following inequality hold for every such law and all eight parameters $r_i,s_i,u_i,v_i\in I$ for $i=1,2$?
    
    $$
    \begin{aligned}
    \varphi(r_1,s_1;u_1,v_1)\varphi(r_2,s_2;u_2,v_2)
    &\ge \bigl[B(r_1,s_1;r_2,s_2) B(u_1,v_1;u_2,v_2)\\
    &\qquad -B(r_1,s_1;u_2,v_2) B(u_1,v_1;r_2,s_2)\bigr]^2.
    \end{aligned}
    $$
    
    For a displacement $a\in\mathbb R$, define $\sigma_a$ on the set of $x$ with $x,x+a\in I$ and set
    
    $$
    \sigma_a(x)=\xi(x,x+a),\qquad
    \theta_a(x,y)=\sigma_a(x)\sigma_a(y)-\sigma_a\!\left(\tfrac{x+y}{2}\right)^2.
    $$
    
    **Conjecture 2.** Does the following inequality hold for every such law and all $a,x,y,z,v\in\mathbb R$ with $x,y,z,v,x+a,y+a,z+a,v+a\in I$?
    
    $$
    \theta_a(x,y)\theta_a(z,v)\ge
    \left[
    \theta_a\!\left(\tfrac{x+z}{2},\tfrac{y+v}{2}\right)
    -\theta_a\!\left(\tfrac{x+v}{2},\tfrac{y+z}{2}\right)
    \right]^2.
    $$

## Source or original work

    Slavko Simić, Moment inequalities of the second and third order, arXiv:1509.08519v2 (13 May 2016). §2 “Results”, Conjecture 1 on printed and PDF p. 3 and Conjecture 2 on printed and PDF p. 4. §1, p. 1, gives the standing moment assumptions and defines the moment gap and ξ. §2, Theorem 3, p. 2, defines φ.

## Definitions and assumptions

    The law of $X$ is a Borel probability measure on $\mathbb R$ with $X>0$ almost surely. $X$ is integrable, and $X^s$ is integrable for every $s\in I$. Require $\log X$ to be integrable if $0\in I$ and $X\log X$ to be integrable if $1\in I$. The interval and the law are arbitrary. The parameters may repeat and $a$ may have either sign or be zero.
