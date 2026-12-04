Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796386366;
	b=T0B6Wc1lo6LqnO5cla+Am3ZuChoV/6v96cmMlfYEZS4P5zn9D3BFN/vJkcJqQJ/qXRH/
	 49k4yDgwEm7b0sTCkP0ZfmWQCmNrFiZ074WzKszDxFGa9FORk5N6uhP1W83ctFtH/z9fL
	 PCX9F6U8BWK5DSIc7KakliLalVEaUd0wRTjw9EVZBSDvcojvdo+KdIcQwRNjDEwIhacA/
	 EXLyZgXooZSYlRKqWed0bZuCTohIMyTQxIoTxF5qxz/WfzTwl5vs5IPri513YgV4EPEki
	 nxxhPiE1f0x2piW+q3rQI9cYdUHIv7/Cl7wi8YOKhslZvLykCamhkspwVbQ65u6Xn3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UK6wEh8W2XrWW+xK4OsRZ92luMyvQfvaMh/oOMcryR8=;
	b=Q1lpnB7Pz6AwB3ve8bViMwx2yqvrLAJ2OHV0M4y3QbfgUFh8lWKy02PCfXU+eR5ZW2G/
	 TxQDx4/aI6UspfJnue8BdVlwUqgqwVWExRMsKJRz7Ex3yQLlH9HL2HKLEERzQ3BGqAFYF
	 uqqa5eAEQ4e2rCvR6atDQppKY0mh+zv2TOTOG8+NWpkXmHAeye54otpFOvxFJ0mxHGlKm
	 vVUIxZuk4vM/XcHVhw33lOxj/SL07FcYOf80okP6V5aOirAIFcIP7Hj52idiJcPyJhJH3
	 ZnmURRmyRoJmos1ftAKVr5VH/4MmFXFT1sYRXQTeh5xDBOfLZAG3We7iBJu77KdRm1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3egL7HX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5907D606A33E
	for <cgroups@vger.kernel.org>; Fri,  4 Dec 2026 12:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5907D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3egL7HX
Received: by mail-oo2-f5.google.com with SMTP id 006d021491bc7-7033e26cb19so233916eaf.0
        for <cgroups@vger.kernel.org>; Fri, 04 Dec 2026 04:12:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796386365; cv=none;
        d=google.com; s=arc-20260327;
        b=nrhD5Ncajxc/yN1YKjhGFq/meZPv5j8jfIJpCynZkW5Yis2E3XsonocjvTxf8p/FtQ
         0NwsSax5fwD78JUgx34zw8qwAK5lYjv2OEH2lanI9T2IE6u8MQ0VNRHBAfEjo9uzRmI1
         /Q0XMcB56TyxyAduc/5se81fRPpjd4+wiZd2B35pSCv18iRVDz+J+qUuNOLJ3pSSI0Yu
         0XG0M2dQ+FubXzsRZfe3Vg0kZ43hmEbJr4k2k9t1GQMYeSuZ+ZHgKXbqtOTC4Icis7V4
         +boMUIuU2jQ4FbX6B6SGGbwk1wvSbJbV1qXzyiWVNt5hi8cAPH+F8qzx+apoe2DdDhI4
         6Vow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UK6wEh8W2XrWW+xK4OsRZ92luMyvQfvaMh/oOMcryR8=;
        fh=x+tKUAsM5GZKHrXD8ripi0pEWe7VbZX75JxF6APp2vY=;
        b=FNU5d4vcxn2ZVfvFJd1Sp4xICMZQp5HaFTLPyEaMfEdHRmOnNbyCVde+x6D5qec18G
         Dyjhdhrn+93hEKl/EYHWeiQm6ud0+7ys7VZbnMXPG+2PhekPzuIyTt0Jn/VImdNQ7Plj
         j9zkN1CNgYk6Yga9MgPT5NuKq6bBSptCgqnojJsVvBQ2fg+NeZ/pT5ai0w3X9Sd7N4UM
         cG7wY+cxRfif+AhAAR04DZcIan63z5iOiatOUGOoQ58vIYGU1GY4+KPgJw5WkgynKIEi
         I6mdelJ7uezxwCbvsISsWT5mKqCOaZ/Kf0NEgNNtcV0Z1BSomNYQQE/29FxG+3asSdPX
         ZpiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796386365; x=1796991165; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UK6wEh8W2XrWW+xK4OsRZ92luMyvQfvaMh/oOMcryR8=;
        b=f3egL7HX7D7Y/bxXi3rAaZPdfUzvE8rzrO8opwWTQOVQzuX4O0dGMaWPWtMjWEDol7
         LzSI8iPB4nnXLyXCL1gXR5FvYgfTxDjWdjeKz26GeLPDyFy9R9YUB0M3YWRxaTFyInt+
         w7mFxR+9uSowtqzuamP4cWZrL/wyPGgRRO3cQ41UfOfY04rRORgmWIBqjWKa7wqtX22A
         Zd1vOtvMe525+Tr3fIidd1tgsmIFymlt3d6lVe9jkoSU6rq+hroyc2VGy8rWhFeFzpMb
         VVy0LRHX0rXEExHn1YOhManzGSxzK01+WmnbIzPlXJmQepZKavYxv7QO7gSC0lMUz5h7
         TLYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796386365; x=1796991165;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UK6wEh8W2XrWW+xK4OsRZ92luMyvQfvaMh/oOMcryR8=;
        b=V3gbap/s5lrdcw4jJtw43f81YLfnFzTom06o+h7oaG3zt/C2+ilphp4gebe6CQOyuU
         nsJ+IXRLMm7UvjZAUFCWApVnqbcjl0b/yPYrxhHeL6lc0w+m7eF1IzXXqFFHtvlsKdlp
         M76C1uwEs0Qkb0WrE+RPBvs9bv6f0xBhObAjpETDzGnGWRthOYhiD/BkWFTmnODDnMG+
         dFShIHZ1W12dbXqMzE57893qVCvapHkLmvpnqqpJcTmOHXYwSFO45S/nQ7Ey9/3gyDyE
         NLB52P/ehFmV624LJk5LNcXOR4uG4yUcWlFRdw9qVqjFpXUZAXZxPs+shkpLeA2g9DVR
         51Gw==
X-Forwarded-Encrypted: i=1; AL+hErEmL6h+Bd54BYiwgKz+e9km80x5aB4vKwmvr7+NFMp/vusGks0umwAt9pvvlSTfroUICMact1At@vger.kernel.org
X-Gm-Message-State: APuU4Z+0c2HYT8ZatpvIJAKqDsa0t+Yu1ZOPjNbnSZB27tdJgFhlNeeR
	raQrc0OF+VRd3FrlJdDvb3Vm6UkGRtUwR+dDCF/IxlF9CpSucEZ0arIfOxWl1FSFxrf8xAmXFc5
	ocMbzl8jYmOCg/6zmeaGC4V+MPCYBuhU=
X-Gm-Gg: AZFdTZfl7VmvqXCq9qAMymVNt/M71IxPuWBiS0+T2bseXE5T3NbNRKncDkW1yXNs5EI
	EVl+oBJvXyO1GT2kBQ6xGUTLNA4yt9WWrwIpXFjT+rvFKME+4KPvfhpChVZImuqPrAdLXiBuedH
	2bTEmwhp1HFQnKCfVp2Dib3aAkPU46laDxRtP0rtDFfHQgagZ0G9qcDkFxgPuyURCYumXVb0a1a
	WTqIKD++zaeam4/0DppAS/73we7wEhMqmfQk9Wtlsm+TX1q8aphRmb/E4SVGOum7qm4kdPTFB4+
	JBbN2cEg7quCtvBfMxab5YTrhua6inSdM5RHbYPpQSZW9rDaZNrFfHfKimW5U+Az/bDInZgMZsS
	hlNcRTwxGxE679sbvrhhTWVbg3nkOb5tLkPshjPoJjoJzMo7wO4iFZn8sWs1BKa7GlchS5P7zis
	nzfhFzgRnBqhwv/+OLuKyDKQerpEexhJrN7xzsD7snS9HPR77IlM6o
X-Received: by 2002:a05:6820:617:b0:71b:44d:4fc6 with SMTP id
 006d021491bc7-71bf206faa9mr1511820eaf.14.1796386365297; Fri, 04 Dec 2026
 04:12:45 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120153939.81178-1-dennylin0707@gmail.com>
In-Reply-To: <20261120153939.81178-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 04:12:34 -0800
X-Gm-Features: Aa3M54oaoVrSbR41ilh7iNRHX25SJpk1IMk9bouVPI4X0pZIST_AtcEl1c2rs8k
Message-ID: <CAGEkeHdbSPH1aUPKgMUVjZc1t5_NkyQjysW5XSnJJ0BKkhBkdA@mail.gmail.com>
Subject: Re: [PATCH v3] blk-ioprio: check capabilities before promoting a
 cgroup to RT
To: axboe@kernel.dk
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, josef@toxicpanda.com, 
	bvanassche@acm.org, cuitao@kylinos.cn, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, cgroups@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 20, 2026 at 7:39 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> ioprio_set() and the per-request I/O priority of aio and io_uring only
> hand out IOPRIO_CLASS_RT to tasks that have CAP_SYS_ADMIN or
> CAP_SYS_NICE. The io.prio.class cgroup attribute has no such check.
> Writing "promote-to-rt", or its alias "none-to-rt", to it changes the
> requests of the cgroup to the RT class.

Jens, gentle ping. This has Bart's Reviewed-by, and it still applies
cleanly to block for-next. Could this be picked up?

Thanks,
Hungyu
