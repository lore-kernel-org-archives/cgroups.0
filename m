Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796696619;
	b=tDIuyuY+DCJdiGWGcw1Yh0p1LKlPWI9oekHEbFgJ1kB4S5J7a/ey/ONnUGg/Cgr/b+LD
	 IlMdKOHuZxWzx4yokCIT2lpGJIf+rGHZB/pUt2of5nTMzarI92g19mxkAvV7ePSGhjWEj
	 lyXrOkzLNtzYxlH+23bOTwWxDSPxklcJMgxIiNgskpHqVHQRZbsll/BEEiCRKO8sbLbYq
	 d/e3wQpbIbLUCp57iVpPIuB3pT/N7QUekZamyCUTCLkqoKI0DNne9FIAasvR7ugGN+Qoz
	 IabAJh9zDTRWr+zWR3FeH5TfK8dnDlZhDvvOi3p2INkN2iYc9ImXTmH4izYBLeUYszQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:Received:In-Reply-To:References:From:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=rq8JP1qDES7j1BN0Xazv+ggQsaylktX1FR9oNujX4DY=;
	b=qQUzyjGxRZReKLFPAhNj4Za+5zAI1AKOgF+AqKdbFgQhqswLT4rsF2NmXfQkPGJXnIgo
	 6H6mP/hFFpI5kvwdJJtzl3qLJo9l8EIG04eQlBzUHAXcAoLEBR9WmDFJhLuh9xdV6hcwk
	 YsqGHUA2wdq9tD2g/Ql/7jEbF5Y7Csm6KVyp69pFIUYSVLA4Encsh+gvTdz8rXM8KnV4k
	 Cx+Q+c9nLjc/aoRsnS6+1wi5+ffqLVpl4Y77eauW2STuaPSUakH3YLD44HaL1sMkeWlA/
	 3+I4OtS+bUjO+hqCQPEa5afx/IozZdxBBAgjfkBbS8wfJJCZVm7YNtFON0herCX55yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLPqjT+L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0B5606A31D
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 02:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D0B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLPqjT+L
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55d30c054dfso43386291cf.0
        for <cgroups@vger.kernel.org>; Mon, 07 Dec 2026 18:23:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796696618; cv=none;
        d=google.com; s=arc-20260327;
        b=N8zt42x3FV9dVcuRzFKUSXJOUU0+BC0o8QKbCgHUgO1PYebeJZButw06xItuX3t1eO
         3Tjp43RUvO2ax2myZCrxpNVMdVLonlebmA4MpCIIJESvpgU4IQM860zV2zIW4y9wI85R
         WDJXrrVeleYYDNyo2N+OEPiTjzXKwNCEkkY5fV4VrKweVv4qXr16bBpJ7U2lJYAma1jc
         hzUMhTbtHJAKU60JASM+yuSc4gpqgCCK5cP0pm/NoxC9j3UvvcTrLLQkYz6h2Cqxq3sS
         wx8KvYMeRvfFSWsqveJtykfObLHJJgq8ftEAYKZ+PORBZXt0CYa2Ty/uSDQR/j4jzCs8
         s++Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=rq8JP1qDES7j1BN0Xazv+ggQsaylktX1FR9oNujX4DY=;
        fh=9SGzz9nQm9Brf5Jz2Z7i9XVqnYWTOk1hVEyJCUQGnRw=;
        b=koJpxzuY/1e32jjAOtMjNmYmfGLMNYwR8C0u9XYggNxWo7u6GpAnR9L7wGUSa7QPlk
         OHqxhWv8yq5u3IKnE6GXkMD6D7k0O2I+oB2hzYHoauk+rp21QeNiLTeNyKNNQmSBA2gH
         SkjvlHAl3wPrDlxvqYSYDW0SEq1u0RRnHE2Zpyz1bsd1h3sAZ7bxba/9PT2n2PLLAquq
         CdQ3H8Llp/w1xFPqAVoj/r8DvkICgLXuf7xqtWb9H/xfWLEkPPzd86E/vNcmdl6X/mQa
         iOIsChiERz7exnp7RLemcgSfffDTgCmBcLYxTg/2fB+nmvcC0fNjeLPiWAH/M+zTRlE+
         P3yQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796696618; x=1797301418; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rq8JP1qDES7j1BN0Xazv+ggQsaylktX1FR9oNujX4DY=;
        b=LLPqjT+LhSnpkhq5LqUKlBCiWXOtIqvw+v1RZbpvGwQrwhGr9OJfEKw2/KqB9onEEI
         tJ53Wfyu0nWUutGFD/LF43SpmT75MrWH5beOwg3zsh7Wq8czudwgX44QbtHxRhdBRfk+
         tk9wD+8D6Fr2C/HhAun290QpUMDS5qtP1vCzbq2nZyWF0WIqG1gbbr/UlccBTT2JHJg8
         SCchjYXsaqUHKlCofnVpB7qoLjEoirNtfDosYQyaARNZoG80WS1V5yAV7ztxW9Gwk6lZ
         B5Xelh0usWJMkYBcVaaF06MJplKzcf1D/7eAThhz1Z4C9YGoiCYBwOh4UkLHle1ZazxM
         cxtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696618; x=1797301418;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rq8JP1qDES7j1BN0Xazv+ggQsaylktX1FR9oNujX4DY=;
        b=2SSMxFhnpXJUkgiLfqN2zKlSGcKMPOugVuuCFKYaY6TviOYDBxJUqw2S5h/F5h8x5y
         9eE2QSJJVOQmvGZSm3eTwYmdCC+hiRS2Sa6F/RwaggnyrbfVWvT/ZXO6xUkIA51aR16s
         hvFHLnTwDIAOISn7SsHL7u3ACr1wVB057S+1c9tgoaw06ln8MRkgkz1ulf4XJ27cydo5
         AexmpjO+a4RiQW/pxDEq/lPssSH4qm5TKnCT//CJQg5exF6y352vX3IXLYq31GfSifDP
         jd4aS4jknd1fH+IwRioafC6aDitvtbuI8oOmPKPZ8F0dCq6ox1IzvuTtZhBmWoF5qM/L
         zP2Q==
X-Forwarded-Encrypted: i=1; AL+hErEJWyT3Bpl+T/UFMSMdmouye9zHLj0OOf0x2TDdazJPYNLcEFcQh99pNNGgkTzd4sryidCZrEOL@vger.kernel.org
X-Gm-Message-State: APuU4Z8EPP0K4/bzoXfHVpq1lBFm5rq9uBUbN8b81EKrTDadQFL6J0Vn
	UErncouFEh+paU8hVsuJZ7kZe5ZnqBZvV99z+ZpllmG9z+PZsV2bZSvqEJhy+6eaPGbyGQRVjE9
	HP2GboAyIosmurmuwXP1jIt5AcdUMHiw=
X-Gm-Gg: AZFdTZczZrFDrrZtW66WIIOvHUdL0awf8oYd3ssL8gaJm6S/yNIjq8OO7WleBE06Zjl
	UoxqmA6nijuI2OShsABgYNrC6aOpiwlQTGG8y3c5vGqErG7pfSWYETqV7WEJ0nR2aWc6OvLrhc/
	9P5f1okWDZbz38inZLj795ZQOnrU/IIPwSa7a5UM/4sfAuejXM1ikS6+gZHmCVazBakhd7zAaNk
	dTGCdBkmooBaJeUEFTuosnWTYPr+MIJGJDqe4wr8tf4o2u3yj9sKSQBr/qwqCqn3WF5B7Ov16lk
	1PbtBliBaYXKV9iEPG8C1H2fSwWgq4L5bufDZkCwtUEkep2iVFa1mEMIjQnCKcPJoGY+O5nTs21
	P7zw1ckyXBJyWiCkaHpMu0LVto7d42IT04l9KcxO0JhEdobZ6Zt1X6orOOtM=
X-Received: by 2002:ac8:6110:0:b0:535:20cf:96a5 with SMTP id
 d75a77b69052e-55e385a4137mr188586551cf.7.1796696618587; Mon, 07 Dec 2026
 18:23:38 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 18:23:38 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 18:22:45 -0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 7 Dec 2026 18:20:56 -0800
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 7 Dec 2026 18:20:37 -0800
In-Reply-To: <CANgfPd_m5XYR+sM4TMEioqHjGqKafH-84UMuf0yf-LovYf+KQw@mail.gmail.com>
References: <20261202210415.517651-1-bgardon@google.com> <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
 <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>
 <DNBMLKXS06SC.77S9LNUVAOAP@gmail.com> <179655145461.76477.1081548912221408111@gmail.com>
 <CANgfPd_m5XYR+sM4TMEioqHjGqKafH-84UMuf0yf-LovYf+KQw@mail.gmail.com>
From: Lian Wang <lianux.mm@gmail.com>
Date: Mon, 7 Dec 2026 18:23:38 -0800
X-Gm-Features: Aa3M54q-NmvMGaOgt5X75S1j86f16FbZs1wLLZkqlZ_RAxMD4pGjuoNvf3Ho9T4
Message-ID: <CAD1ZK4bAKtbzHf48-DAYHSMB6so8nXb1YuwxpEw58ONLy66S7A@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Ben Gardon <bgardon@google.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ben,

> Thank you for the interest. I will include a free memory watermark
> policy in the next version of the series.

Thanks for picking this up. I'd like to work with you on the design and
implementation of the watermark policy as the series evolves. One part
I can take on is how to keep a proactive OOM within the chosen batch
cgroup if the selected task exits or moves. If that fits what you have
in mind, I can sketch an approach on the list and work with you on the
follow-up patches.

I can also write a selftest for those cases and try the policy with our
mix of batch and latency-sensitive workloads.

Thanks,
Lian Wang
