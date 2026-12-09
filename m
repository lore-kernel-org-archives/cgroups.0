Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796826181;
	b=5gtCxD2Xvi2x0UgtKPsgtldPNgtIGw9t2Zj8G8l7HTJbEUkMyYav4wZF1WycvY7UTgZt
	 qZGpUp16xAOBqNyz55FEcU5xFXkeQ3Hx7OntHwJBWp3qJv39pT45NUVt7GvKTCHWJlKi7
	 YNs5MIdfsQOzCXk2MJ/IHRJuBuhCC4RLy6LVW74CzIQi/cTRv4AHiRrINet/ablEgFuRb
	 t1uepgto+zbPHVAw5Y/2IEleT+tg8rSnqDxSiyuT1mB0RLndSmXmHx+9a3+Zs7T7fYRIG
	 4pq0IYpKGgPnSioPQIsVWiVtp6FVURes62s46f8QtTS5DkYATk7bDUGbv8Tw04VEUeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Mbn3uCs3F5Cauk4c25Elj3lr5uCMTUJHJ6dntm8PKQo=;
	b=ECu7nOE2kUTXv6LB2gD4l1jnVrSOAtMH1fpGLgW6mWRM2GSNBun9DTXloSv4MqNa8Mvf
	 7860MhHQE6DDY6ckdadY4uVBZo7gBuT9SnqIstkpGCkKh7YWI9/NhWs13TYkoiYIsJ2xz
	 n7+RyNasC4IQg6DQCRxgYQQWiknUh3cpK/zbiy840Y1mrHSP3GZEMdyXTfF72NkBaMBq7
	 +GpFdLAX/4z4oIDosxboClW+J6M2gjxohbazPNYqbE683WJpkbx8AazKCSXbVtnhFIORk
	 OjGDfXFD2WxcRMGVRtVVAp+kjLsWGTV69ijy0qq84nKoANbJoC8f8Dsi9EFjbFTVUog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ToSuyM3j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0008A606A31D
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 14:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0008A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ToSuyM3j
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1235329f8f.1
        for <cgroups@vger.kernel.org>; Wed, 09 Dec 2026 06:23:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796826179; cv=none;
        d=google.com; s=arc-20260327;
        b=nMWtVhjvddSVgSMLytJpLRUsaiVCSbxrwCCgYIFkInqVnMZuJZD4SGLjaJipBwoGzC
         TB0rFtj8I5vnTeYweWnwGS1/VsQ3vkVrLXbFJZyJc6kMVJkLk0y5/cNvrI14vqu9mjyt
         8ecrEKJtjYVIAbiRq5qs5n7fnqROEy92+mRpEO2rlYHz5AlD8El3aOfZ/SqI4su911nb
         7hmwk8P1qYswcqfJBOCr1BC2zHZLhgipWeggiYLrBDFHkMHehtL/YWkbB7MuAwXq5EH4
         DrtUsYxGb5Ar8kDQ8pfbYB5u45IhKs170NCetyWlVqrjMRx7LKZ/fGnZK6uSw2ejTRKD
         KmPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Mbn3uCs3F5Cauk4c25Elj3lr5uCMTUJHJ6dntm8PKQo=;
        fh=p35loMPG9wIN52o12c+jlFx5+q8kFdorX353ekOV8zI=;
        b=H0Qu5i0tBrNDnzg3ea6Ng31zLe/gGztcqIgKA8a8JqYpOXXXUOCisuoRy+DYA1yNah
         BP5v+epg162JNidt6LIh/2rsnhAtbrSmFxPLYC/1jl+4LCZPo2ZU8JbFpqArIkM4OjKo
         fPiNkZwfI2I4Kh7IwT+rKmpSvTvJ0ZQIA7pp7FsOeW4NS9jqqg42e+hnHVXXFCZkBuyJ
         H5TVbxlk9AU0pcjlhdxvF/KDKC2uUj0STHdhQWlV0hnlTAInanZzAZS+WqtXXsWGHznp
         H5p5IjVXiaCKZautAgsAbIcf2F2ZH61wP7qdnq4S15VWgPvd+PW2h7wKBmXsxNVbGheC
         /+EA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826179; x=1797430979; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mbn3uCs3F5Cauk4c25Elj3lr5uCMTUJHJ6dntm8PKQo=;
        b=ToSuyM3j5LXPjT2RQ/hkeOfzKbzCYomwSTABLQKivOn2olT8bcY4kzldgEYxbpR/kg
         3E/WKHSKMep+I/x/bO1ep74OcCzu3o4pQ9I8kpYb0HQ0lMY0322wMn7LgtrjtEWXvvDX
         OxVtzZErdeq7LQKhee4h8s/MoLk5uAgqHneP9Vl2JqvtqRo0PGTuMAT5rhNc7RFwyjIQ
         g9ZrpC5DDDAEBX9PXj1u/uIwg6UAprwKsL1LCWZXH25LG51JKBEoHc/O0wiHpOe2/7vM
         gFH7LZSV9i3a/8rGmerij8eDRaat3FEjoy5qs7Prw/vJu69m+NKhIO/X3uYqNtIEiNtW
         6qrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826179; x=1797430979;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mbn3uCs3F5Cauk4c25Elj3lr5uCMTUJHJ6dntm8PKQo=;
        b=zGitdID9Q2y5FUbxwcsIS2yxIzxmHxPt1O9U4FEaNWae0opyP5Ka+5aWhH0/WrSdaM
         yeyBLFD6K2Qzpm24DnRw3FUtxM8KniY7bDbYOfniG8+HKHEIjs4Y8n9WkPxeno/3P8IW
         cu0+5v20igOdcw+cCf57zS9i9zpoYi1VskKXqe2dJotCODDOpZHHKvOHD1aJsgztyQOK
         K+fBhXhMCQIuQ3HDTaVZwemSfVhXjf4ArFAupk/WF44DLf+ztreZSOnoTnWVtq1462wT
         Mv/3E7WVkllywmhb2U9g4u7XCHrni+MTqYrjTBOWxnO10eL/F0bS1sqEPKP5wX+yDjyT
         0agw==
X-Forwarded-Encrypted: i=1; AL+hErGvqfDv8loQ6uAs0dBvLLbK3lbK77d+INTud9r0lPqYbfvchVgUBtWTDt/b8GfmMYY1ZCpOYJkR@vger.kernel.org
X-Gm-Message-State: AB4q+uGhx1QJuNxNJcPM1AtMdZ28pfShlICG+ml7Ig4Wei0YTTmxbRQh
	QfyGSuoXrlTcUrsGgYx75wLIPjkqXwQr/ZA508c/tatT+5K4YGU8jM2E8tch5uMhf69rwTuH1Iv
	XhesEvVHWD5Vxv1eiPpIlSdJdpp5jjkE=
X-Gm-Gg: AZFdTZdeCZdWkhLOnxIHOsOlwBw9YdIirzMyLmeO8mxDeuXDtjJHH8VKXfk+LUmBmgZ
	GXm1NtVe1cOagyaH3nFvfhNwcmx+ZR3cykX5ORdbReL5pic5BJeLriPbRIE57nH3e4+BOu5hC98
	X3+f3aAKNRMlMoB/0hBCqT+U09HYK96dn7xy63eYeO7cigMMeKXtOydsSgFn8QZLKdBvn2+vHo3
	ltD6y4z9AbqGfpqoVLB6wizzyGhXwkpIpVoH9U0lqQRsSo+FL/C6HUmyoCYMswsibjcnIfQDl2X
	+YZ91xSuFXUkGbrTC1EDqOqRGSqbIxM706PDcW37AxFqEvIBz65oqcKsPL1Bi5ETXfEkgQH9RO/
	x5FXGD48wxgFdbaD+JmH2QqA+l5odNZI+tnvYxS+YtgCGHvQe2EpNCO9MGXTxd4/rQl8Fsw0LSz
	49jDrh1lcfcP8xoCYErGkP5puq9htO+9sxqzI4IZO3WhUWI1qS8IkGcQ==
X-Received: by 2002:a05:6000:288f:b0:4a7:1fca:e537 with SMTP id
 ffacd0b85a97d-4e046cc5205mr5537930f8f.9.1796826179262; Wed, 09 Dec 2026
 06:22:59 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208222554.1468689-1-yosry@kernel.org> <20261208222554.1468689-2-yosry@kernel.org>
In-Reply-To: <20261208222554.1468689-2-yosry@kernel.org>
From: Nhat Pham <nphamcs@gmail.com>
Date: Wed, 9 Dec 2026 21:22:47 +0700
X-Gm-Features: Aa3M54rCojWywuaMATnKtvovEihSOkpHoko5vhKHU1l4wWEofIZ8jBo94y0iSO0
Message-ID: <CAKEwX=N1dwxF9aF+DKHB1f33j_2HJ41L4oLve9fO=dOHMzCb0g@mail.gmail.com>
Subject: Re: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:26=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> A couple of callers of memcg_zswap_writeback_enabled() hold the RCU read
> lock only across the call just to pass in folio_memcg() safely, which
> leads to annoying to read error paths.

nit: annoying read error paths? :)

>
> Add a folio_*() helper that takes in a folio and takes care of holding
> the RCU read lock.
>
> No functional change intended.
>
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Reviewed-by: Nhat Pham <nphamcs@gmail.com>

[...]

>
> -       rcu_read_lock();
> -       if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
> -               rcu_read_unlock();

Yikes did I write this? :P
