Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797537628;
	b=luuJOmVKWTCfpqUmraQjbw2tEpaMCfwfVAN6gi8SBb8zqHp0thdpGLhcs+6pzCaZCFMm
	 QVimM9/WGdPnN+8fwxQP6FhCOLD9Ex29Tv+CcHh6DF1830KQQKmm0ZKlgJu5MUzHdiOK1
	 fp7qN98XNecz+bYkeSRdOY9irrvkpLT8a2Oh+eCPrvs1+u7QbMEu1MyYfLmmvIhbqgL2i
	 gHyyWMIiUGdDuuuUR3Zn6WB0O/fNW8WtASn5SFBwgSQteIxEbtgVAU8sMzbfQq+aErFFI
	 PDND84ofAL8EzJGMUFP4lXsdBFLENINUEtVrHXiLWVUGCe1AoOwcOndA+4Xc365sY8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tn1LaH3iUX5cSArJqTahToioe8n6gtMrzjgX7w4ngvY=;
	b=ZVDt9oWgR5oeb7uilyRZ/XPPHbK3r1zj60yAgqlvhxjtPRmBs3zFOnSb+XyBruu+qRTl
	 um+/CIehvLo2zYrNvgBGqeDeYKP5ng0lh1E5pPqzgOZBQjxgIT/HTSIq+qn2H2oyh3n0U
	 u8pfGniTjXG1daudzDLWknAK/wjqA53cbO1yMpLM0PC94x7DgaPQ4F32FKy3fd5J8/OEN
	 YVwInRktLgO9JGKWKE2pJMmLeG33tPZZqtHbTKYZOoCW2AxtFdUJDwxMcwXDDq77SHzKT
	 2tC2O7p3vcnAjX8AjP5W8WV/LCnKmTnBpE3VrBH64Ke6yQO0RXyH2UgJLyM9kLspTcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jYafC5RO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7264D606A323
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 20:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7264D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jYafC5RO
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so11434795e9.1
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 12:00:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797537627; cv=none;
        d=google.com; s=arc-20260327;
        b=HN191ocUybjWH+Z89nMZFJijxkuTTLuBHpoa1JBRkn81Fx7a146vMAytWWA6UrORXF
         0Y9rbu9eAi+10OkYlJ3DQUOqfXBoS4s6hCmV3vH/m2+RH24QRBStFNrJOHit+wNR02Zk
         DVdHsKZPy8AbEd0M7yT3z2/PkrCa9raK7YxHeh6mCB9SNCSSubq15ZIRBiRE4xpVvbat
         Xb3FZctsyeCc2apxuk+bq2av6i7EYaJhWNiIHiQWwMpGb7emJDYQiYA4kveZqETGhfJi
         osaOebHmC9zGSmJroR3HNJ1MPlMdYK6vVtrI9i9mV07pumFp34TCRNFR1eWrWD8tllOO
         NlYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tn1LaH3iUX5cSArJqTahToioe8n6gtMrzjgX7w4ngvY=;
        fh=OuuPlL5SwrIVvWYw45+YFF9015k/ykRreJNbP6LiQ/4=;
        b=eu8OHORo7s/tYKW/LNTIUI8y3U0NZfUItpEnzerR0eQejNWVtGhisSu6TEiWdkdfmt
         Hth4mXFgTayCQ5T8r2IYZztcwzR0BMFCsYnT+xn9OPRJfTqlpVkR1A0Fy9orr7HHJlhk
         ktNq4ifNAnxWlSYOHqD20e4gb2M+lXG8AG2FKlBwbbqwk59HJzp46welNbr7MnglG7EX
         cGs0oPmsLSFkxk4W6DkaYtLV+sxWmuzIWRGUpuJX8VJ2VD5MNDxWJ6FgK/uWdAuKD8KG
         vWVqGJucpQc6114Dg1mmEgZR0iYlAseK8uUlwZ7PqH4X9nzmhoZE5NVZQFMcvWJkLcGz
         y1mw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797537627; x=1798142427; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tn1LaH3iUX5cSArJqTahToioe8n6gtMrzjgX7w4ngvY=;
        b=jYafC5ROtK2FrDtfM9qwFEi/AVzTMg+TCQUzMdA1472MyW2Zei0MtkVe3hGjlNSGSi
         D8OCiFjqL6eUiKFlJY+0cnfGzgWj6B1MhEQaD7s9YoE9UK1bUdq5Hm9HIBDH1zg7ErqE
         v8hyP8T/GGTYP4KZK0XLDuPWkKtlM3ArloZFitVx8oNHJXtLUiohYAbXas3WrYU0ex6L
         CFsw88pn1PT66XAX/jbcCi6ujikPir9DfzzjyNTzBuX9wn2CpuWqL8//7+XA+tt7vQZZ
         YOYJB6SWzPK81A9LXXwroGVK2zDgnlCYYYpX8MnT3+8TCbMcPh/edimfZGCIybOLvn1J
         DOPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537627; x=1798142427;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tn1LaH3iUX5cSArJqTahToioe8n6gtMrzjgX7w4ngvY=;
        b=qPOCkb/y2HrMda5KxZ+nb/vRzTwpWG3BAwnK142TL0bzfMUGj36GPryU+EbJZLzSJc
         y9eaOyMlYI7eSalFJTc4qxAeV6Y2pd/A+VqJmn+gcwKxR9aQ7MNgufFbE/kgCYU8Myq2
         3MFqTidxD2b3Hk/C3tJTZbFx/4lAUq6j2OlRPLfZ5bP9X0mnu6wx5WmU0346Vy3zFDxU
         LrdBZKaS68/7/9EXv6ZO74/fr2KIOnk2wOZZrhHtAaz4xwRMDjSvAy22II9LmsmvimpE
         HDuTA8CXYxibHS62xXKPdsRdNm7myI6uPmkvsiBWuUhZFLWx0qR85bXMHOcQVOniXwxq
         jQmg==
X-Forwarded-Encrypted: i=1; AL+hErH5b7biikKcIYofhfsWcp+WB81596enG9xVUUcksPTzmB/z0HNFOQPXokyrRe6l0XM4slvQ0t2Z@vger.kernel.org
X-Gm-Message-State: AB4q+uFXiOHEA3DkUUbJb2CFKhzrcB3Onl9g5nUx2sL1W4obpqJ6agyl
	p6Sg856R+2gV4vGf2EZGHk0KIWA+xmdUfomxwHCz2tYpK/fn9WkXVNmGf33lKz0ZtgPY4Y22yAB
	hmMNdZkH3wJS0nM/qtk38yofxGJr02Y2ULiSfLWa2
X-Gm-Gg: AZFdTZf+JLlG0Pr7l8BUS/ojMWhKzrJbCAfGaUV9v+Lcyu7J5OiTRP6Vn/uUNSe3s4U
	iPIdnh+vxWb7kWgao/pxIBZXsKlp0o3a4Mu6PnvTnSR40SuYEjTof3UnwkAXlCA9n/twC1HaP5U
	FZoZ3Vc/IyrcFWjctwaRkCLM5T+NTqPzwH4bhgfT0SgmIKHOpF/HbklyWCnhOGBR3SlPHAdUS1U
	jD1ueOIrxu7kNVZIbNoKMCepSJstt4Tty7Hk8Emos7fdhN0LXoI0BMmsBfO0t46dmkCFL028MCN
	L3zcZ7m9i8onHFKSUHHiakWhXXlp3NInXXFaClvvob4F/JMY7viFDiTtbK3LKRryfo4QSbFDRTW
	fG/GWUeqf/qrItQVcml2IyMnY+EzpwV1P9Au01XkR2fAwDjflQLBgNlEscg0=
X-Received: by 2002:a05:600d:82e5:b0:4bd:9759:e0d with SMTP id
 5b1f17b1804b1-4bd9e0baff6mr52829835e9.16.1797537625945; Thu, 17 Dec 2026
 12:00:25 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAD1ZK4bFLup-aPQk_vJMncxaSL+3RDDvoXDL=Pc5tPSPVqmo2A@mail.gmail.com>
In-Reply-To: <CAD1ZK4bFLup-aPQk_vJMncxaSL+3RDDvoXDL=Pc5tPSPVqmo2A@mail.gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Thu, 17 Dec 2026 12:00:14 -0800
X-Gm-Features: Aa3M54rmRdOFR4LJY8g6ba77bSOHV005tFvbe_Sqw6l6hB2y5eqIw9bW6uSI2eQ
Message-ID: <CANgfPd-H75hZjdhfmkE_esbfrRxRYdCQQ13KM3Lkt4tkt+1gaQ@mail.gmail.com>
Subject: Re: [RFC] bpf, mm: Prefer expendable batch jobs within a memcg OOM domain
To: Lian Wang <lianux.mm@gmail.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>, Chris Down <chris@chrisdown.name>, 
	Alexei Starovoitov <ast@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, bpf@vger.kernel.org, linux-mm@kvack.org, 
	cgroups@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:59=E2=80=AFPM Lian Wang <lianux.mm@gmail.com> wr=
ote:
>
> Hi Ben, Roman,
>
> Would a policy example that prefers restartable batch jobs be useful
> alongside the reactive OOM policy in v5 [1]?
>
> Consider three leaves under a shared memory.max limit. A runs a
> latency-sensitive service, B an ordinary job and C a batch job we
> can restart cheaply. With A marked AVOID, B and C still compete on
> reclaim activity and usage. Marking B AVOID too puts it on a par
> with A. I'd like to express that C should go first while keeping B
> ahead of A if more memory is needed.

In the next version of the series, we'll support a scalar priority on
the OOM_SCORE_ADJUST scale, into which OMIT and AVOID are translated.
That will provide the functionality you're describing.
I'm just polishing the series and running it through Sashiko again.
Hope to send it out before the end of the week.

[...]

> WITH_DEAD is a separate local change following ff056011e9f7
> ("mm: memcontrol: don't lose track of exiting OOM victims"). I
> allowed CSS_TASK_ITER_PROCS | CSS_TASK_ITER_WITH_DEAD in the BPF
> iterator and used it only in mem_cgroup_has_oom_target(). The
> candidate walks still use CSS_TASK_ITER_PROCS.

I made a similar change in the next version of the series.
