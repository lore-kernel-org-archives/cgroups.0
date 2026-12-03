Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321813;
	b=Zp0jdeSBHG0lSSE62Q94AG1wHYeMYsLSXAErIIHjPfCaGrBSnRoA7mi+/HmzD9XzsVzm
	 hbhd7HwAddB8eDRR+Hyv8WpWYBZtESpMIf6Mx7YPAiCnSzjy4cgDFJJqCj/1mobHJ9SLb
	 BFt6AsgHHpiJ3sQ1Dd5aQCNj02vV/EX6HwaaKIb6hfATxXrij0VxoevcRret3wFY5GLEo
	 5exJIlz27edBRurcbyDyO1tnig6ocAE+66VwQq2AFUyVJ7s+d/SnEuZi6WW+qkgbUm39S
	 8dosdB98bZRVumKJHCSSyDYEHv+gNn+CSej/AnT23rGZizalgunXgIkDRH6PhdA0uBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yrrHt8Bg6AJIT93S0Y0wjkSfGkPNTg9erL0BnTRwoQA=;
	b=C35ieciIUzKsfsI72PkwOSPVpDsrUpTuYCiXS485pYv6PSk+mNksLxKMo/bf+2LLd9Gy
	 VxuTKjHZH2m1Az7rko1gaB5XdogkW2sA5J6s9yDyTUpAocjKVJvX4bJserzLZsjJVxE5b
	 z5D46+/6V9iBFrwDrs1U+oq9UhR0N3dGlf/hyVa0IG4V+A/SfPf3Ws7Se9tHE8u/+9KDr
	 6Q9n1pirjdsynOPeXBIw8xreuhpzmeNGEKPQAcW0s4qdmJ8nuBf8dGL3RksokHRWS6mwE
	 W8zEbQ25ycPkQM6N23SUPk5TQ91We7D25nt1ypb6mRAmDICdJUxCFwmJx6zL9ByESHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mu5edYx4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B49606A681
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 18:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06B49606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mu5edYx4
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb606491faso291975e9.3
        for <cgroups@vger.kernel.org>; Thu, 03 Dec 2026 10:16:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321811; cv=none;
        d=google.com; s=arc-20260327;
        b=iTUgf5NjUwITPVt9jNM7oB4B6Nvb1tizovetP1UQWAmbhWXpZ2YbOSnbVd0PH+4DKu
         3lbXqQSLPAWf+yHtx1tIuoa9mqKfNlJX2GkmKsyAvEgZFknwklUn/eogdcpNid62xnlz
         ieT7Q5+gKg7Loo0+Ir5S56ca9kaa77a5AcG2vztG3sUHbieXTtbpSawtygpC6pQ4G4hv
         /sZRc/U1FT2YSCIh3MKlgsBn3EGypyVwfKI4mWg7AwcdmDg4pIHouAFm09KSGntyxvM/
         GHJPwsSWdGBZ1npuoWoiBiedXdMDJgIVUiaL5gJJfo7uhAJa2izfaBPzQgBD+LdH/O6s
         5F8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yrrHt8Bg6AJIT93S0Y0wjkSfGkPNTg9erL0BnTRwoQA=;
        fh=h2Wk4/sZW3QYmYencD580kX5pFp+4418wdYiBhDeudc=;
        b=eriWKbmigpYzy6LOkZHcnAVlrD6W71X+PMZ8TeLFXIa9ryvyQdF5OzSP1MMnqqKsSX
         n7q9XCdJ2q/iTFs/m1oN8Of1AL/3EY/YI93xPa2P76Tff0tcbKsnNvewytD0Vwfwi9KC
         ZMiBC8+F/CWERfiteFs3Mf7a0Ybl27ise6nECZT/57oiTcnAAX/8qUcVCQi3iqdIvGQ/
         c4TXNKvvt3VdHkgJ3KKD1zkBhdY2axB3QKK6EXRG0wU+t9R4ISnK+MIvctgnGfHx58nH
         tIg1As3Irl3WnpIB1nMz7K525AyakOfot00DeHbtMoZPxZTAHQJCtpaT64R7gRsNXFp1
         F4YQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796321811; x=1796926611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yrrHt8Bg6AJIT93S0Y0wjkSfGkPNTg9erL0BnTRwoQA=;
        b=Mu5edYx4qTdXxMo1wg7b9xqG1rMd+8DGb3Yg7rZod5T6cUH//pMtCM2Z0zP0I5r44h
         Txo2CZk5Q6/gSVbQ7F/n2N/JmPuigYcaotnXmh18nR5nLz3+UIHipGeuEi6/h9a1kKHF
         vcEaMgvdwMwGG7bo0BO2vK0LqQnNwM+gohwesvLs0ZlDZJIXDx+xlsEnFt+rb+YZY5RI
         zn1q8x2hCQohm+cgTNgETuuMNvnyZY+iLMYfALqz+mFBeN3/mJQcTbh3h9dwwcYeQxKr
         UylzEN6Z9qyQMhHOwjikXbOA8OQBnA3vqaQHX2Cwtio45wnB5y1OR7iyGlLLkdw6OBRC
         vA8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321811; x=1796926611;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yrrHt8Bg6AJIT93S0Y0wjkSfGkPNTg9erL0BnTRwoQA=;
        b=ic8AxT6+DA7Um8119TGsIMT3XdS942+qxaPJYNFyxK9yA0KOp9qH/G5ylh6hcuepWQ
         ZaL54bnqXd5zoBOJYNyVz0jer2Hy399+v9aZUTgBzXLubQeqPH36xKSE/SnF7g8VYmz2
         PnsyqN7kGetkTjkTxAFSTD13oNBINmhXypifhujw5zf9bo5YQ1OyWkT76QClh4aNXB4x
         ckvasL4UlJ4sRr+pjA8xQMlJiwoSRbiyRpXEKkgv826NVdDp/lkOYD2H9pBzM8AHwxfC
         bnYGzXIzVoh91TOechn2mAXveIudum9+guja5T3Jfsb9LRwZABwqA8EZizgnDTC4On/e
         xHJQ==
X-Forwarded-Encrypted: i=1; AL+hErG//fZFrJjabvI4aN2VcifLmCT7Gz9Z7d81y30lySSwZxs/sEUgEFT+NuNEd5j8ufPI9N4RZHBj@vger.kernel.org
X-Gm-Message-State: APuU4Z+2uVUDpdJPEiD/jZfokQ+Hbbibffrg3BjH/vzWUGU9awJKrbbD
	M88eunHyhl9qlhy30d1oU8Ur2d6sGyPPp159eKD8YELfFPSw+/++bmvDS5W6nHMnr92pei8lCX7
	ddE8vN9TLxVuXs8z+tbVPd4gna9lSQK4HQVAhAkWB
X-Gm-Gg: AZFdTZfve5DIUdVIPdpsAYe+XRgg254SkCqRAsnC2YeQztahAOxBVQPCcTZlhHCVE3+
	muhmpU/a+/8sbgRQut2ZEI1TfXBou3c078C19vbEtKs1J/cMg/QTbLysBrk4kNpwhXpMdYZLm0B
	I4FdTzjLrL0UG3HUrT5pMlGq2xfhcdA/vuvWLZoteYa5Jdswa4viAyY37O3SbY8+5ncaYOiPCOR
	r8iyW8UWTqd3ojYLsp+ZRuaAGqGTDb0LJMXQBk8jX1YYbr7TqeyOrNTzrFHonegGfUp18N8RYSk
	a86FFFTQEpSaEq/AZqiva9wNtgYp8txrG+fHwLW25BIZl1yvto+6k38Vq+Tr7hOM6MjZUt539Ix
	7wwZyE/mAszK1YuWm6O6WHtn4QpDG3eqUvLsGAo07ic0PnuBGeKeDCdfWJg==
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id
 5b1f17b1804b1-4bb8882445cmr815258585e9.26.1796321810875; Thu, 03 Dec 2026
 10:16:50 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com> <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
In-Reply-To: <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Thu, 3 Dec 2026 10:16:39 -0800
X-Gm-Features: Aa3M54o1wFFzoMXia1Cp20jzW-G29nvSCaxuMgXFrqee97T8DlgFtI5IdpJJfDo
Message-ID: <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Tejun Heo <tj@kernel.org>, 
	JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:24=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 02, 2026 at 01:03 PM Ben Gardon <bgardon@google.com> wrote:
> > - Patch 11: A systemd-oomd style BPF OOM policy example and selftest.
>
> In v3 we agreed on a production ready policy that users can enable
> without clang and kernel sources. Roman agreed in for v4:
> https://lore.kernel.org/bpf/87zf5x1tqx.fsf@linux.dev/
> but this v4 still doesn't have it.

Ah, my apologies, I missed the commitment to the policy being ready to
load without clang or src. If the systemd-oomd example is acceptable
for that purpose, I will figure out how to make it easily loadable.

Otherwise, the first application of the policy we have at Google is
proactively terminating processes at a global free memory watermark,
above the OOM threshold. We use this to prevent low priority batch
jobs from affecting other jobs. If that would be preferable, I can
include that instead of the systemd-oomd implementation and make it
auto-loadable.

Please let me know which you prefer and, if you prefer systemd oomd,
any feedback on it.

>
> On bpf infra side we added support for struct-ops in lskel.
> So there are no blockers to have builtin bpf_oom policy in vmlinux binary
> that just works out of the box.
> The user should be able to load a different one, of course. Ideally signe=
d bpf.
>
> pw-bot: cr
