Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542379;
	b=lKvOoOMaRjdVUm2MXWtT53H5Ncts5vloPF7UtPtrTeYHFt6FOJH0qtYkLEfPkmcbgzju
	 cDsCkF6O1biWVSBvdMSmA+215NOEKNnlSH2IZXcSz8asatQbELpRH0ZCrHOE4AoVEuPv6
	 7FiE28frr8yNoqpmGWUoInqnYpg1BZ7100uQOJf5Yh0tvZxdsrXpteUjLw8qcPxHV7H3g
	 u2P2C5ZkR1qOwma5cZtYLHny77bKjbg+vcRS4A2dNl9jSOMYs73+Tuz8VZX8hpvm0smL+
	 GP4BqG+lTSyw9ti1TyokP0VuknCZvRW2nkPFIOwqII5UiBf+Nc0X2fvGhzh7wqHObHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=HiciSBdfXznh/c3bu0M6vqawwF9sVW7jpJcoR8Rp3z8=;
	b=utSmvZBLVnWS7GkN8ppLavL/SVtVeeq1Xqi8MDlhnUfiJE4DHWL69p9DID5Om6INfvdp
	 3xXgakurr1GDjbY/cehRnGdErDEdakWU0S28lhJIv5XmFqe426tCVnqIQtPohKnBeawyn
	 o5NwN9paeewHqa/A18bd0rsfSoweLJHNHOwPN0iIS5LX9DYqw8Xf9wJLfY4dHI5Et7XmA
	 bNK1W+48NFKBO0Ayirwmq8E6oCyUY4CVoD2pbDUhtKCzWioVy5wSgVa3TMtW+o8T51/iF
	 0P2fidFHqm+4N5LPT5uijrnkfjcFeViLqrjUqd9WBzYIw9NK3ZRNW2SFPeFwEqTr6vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kJJSITgb;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E076606A33D
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 21:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E076606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kJJSITgb
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso1704227eec.1
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 13:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797542378; x=1798147178; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HiciSBdfXznh/c3bu0M6vqawwF9sVW7jpJcoR8Rp3z8=;
        b=kJJSITgbXiO08bm/3kHjWgrV4Y1o4Y6BMFPXR9NsE0mSfPMchvCGjjJghbrdhV/2g6
         7Jt4GoqJfC1ssLQEXqC/7qD9JSB86KZLRnFsVosPkQR8Xg0pGVhXc5DBGGp7L5G9daXE
         yT+DgIoAozJ1EJOsrcfopeChjJt0oantcv7c5mmdnXP03nDA6NiJ4KpMwhOoclBiFi9m
         LbC3939yyIdcjOXQy79ctMWJGaxHzwToC+oo4XU7RIe4peupcj62HIXcx4Rc75+p8x83
         jDsPML8yltg1rKq9ykUNs3gKoR3uVHbr2C/ccmwaVgNA+ageOYWHeLfMRWHZuWGj2Y33
         D7GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542378; x=1798147178;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HiciSBdfXznh/c3bu0M6vqawwF9sVW7jpJcoR8Rp3z8=;
        b=Bgmdk/TTBa/yklHBZuB+fpjA8TwypEyR6O+b8wLiUx+eIdnVVtePhhxv93RPwGI/EG
         2uLnrVVoZSkHJ1ZmckngRMakmNPpMEN/LrPaq3WCKQJIistPU2r/HF2V7kmvwJrFT3AB
         ByJ536AWlb/bGjkzql1PvesudKAexBubgRELRDQm8vhEp061J2Q3wH6vkD6EEqjChEne
         z6EtTFKDysuyd2a8hJzVJue/kq4iVfBSb9+WDmAEwmkc0T3FGei4UIqrH1GbQNe8EW7Y
         CPJj5F+NC9Zqplnl/nEhZpsN7/F8/ddsU1jM4OBsooGra1Pi3VCe+pVpP1qnTortcisG
         W3jA==
X-Forwarded-Encrypted: i=1; AL+hErFnTsXxWahq60pgTnGtOqVQzxENPKuR4yHV5/EKh9dQuwEji06pvMBclV557N6VRIO2Dzw3gAek@vger.kernel.org
X-Gm-Message-State: AB4q+uEFZdVwyZ3lPnxRigw5ThMWcoHXGZEGoC0YZRNhTykX6+K6vYmp
	/jYjXLorc3igaAxzALdo8YhesHsnUMVRrZ8iDYMfWbhz4OdC3whBX+soks5PMQA8PzQ=
X-Gm-Gg: AZFdTZfYQZzCpyXjHz9fKHKBVwzert1Lg40Jpn0e+hXDuj0fmVqv7acuo84y+ltCrP/
	Xlzuj/mHrDKSfjk3lXw7WyND6tOx7KX6wEnktIbn/muEPaTuVjmEb4A+Dd7CczeO8HCIHUfcP/c
	dRsUyhhveW009rDc+WJVFZxY+JBwnZsVP0gHKYSqVWiusOwoXhlhQOH5EQE/+Zvu+VEVtWkhxeE
	QyaxFwp7HhkeCB/OUvs/xHnIbSTkGOOraYBEWTcUHnRsevIpOEjhtoTQr0+7uXfHSqj2LPbGnJN
	yTzIh8xtG6cqySLrYIpYIBjJ3eOP2UH9Hvt7DAoaZ+iZuB5F2AsGYVGhYK6nsWV0yT4yD9G25gU
	kJ6TmNguQpKJ9gL0P6LARiVSNAWGeLNmBj5tRjm71W6MoIwIwbs0Kht7GLoflwojPuPG3DRuS9a
	q03BruSEPS7g3uKveBArUlxg8xtuBq7aZsi8MbA+5q7kqUqEOAnBavnBD+0H9hSwUNUX7Tgixm4
	5NMmiE8t/GkBHdXKNccyo93jya7PqyNglE58w4waISv7Xf6HYmO/rjvlDf0biFMmTbO2MKHA6/h
	y7tZT3EArHpGHqxMviv/Xaz0ANtb4SnkjdSC1fDadfExfEem7C/LeZ1CfuU57AvB6CSE9uu29+X
	g7rvvkU4OTBN3mdwWJHx+L21xA51ffUXcP9eY/TozMJpCQpJ5bul20wor0VvsUkDtb1xfPg==
X-Received: by 2002:a05:7300:691e:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38a725f02ccmr4233780eec.20.1797542377686;
        Thu, 17 Dec 2026 13:19:37 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm20701871eec.15.2026.12.17.13.19.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:19:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Lucas Jacques <contact@lucasjacques.com>
Cc: tj@kernel.org, josef@bacik.io, cgroups@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261217121929.33229-1-contact@lucasjacques.com>
References: <20261217121929.33229-1-contact@lucasjacques.com>
Subject: Re: [PATCH] blk-throttle: read jiffies once in throtl_trim_slice()
Message-Id: <179754237685.554856.5103037915867137627.b4-ty@b4>
Date: Thu, 17 Dec 2026 14:19:36 -0700
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Thu, 17 Dec 2026 13:19:29 +0100, Lucas Jacques wrote:
> throtl_trim_slice() reads jiffies twice: once to set slice_end and once
> to compute how far slice_start advances. If the CPU stalls between the
> two reads, slice_start can pass slice_end, and the next trim of that
> group hits:
> 
>   BUG_ON(time_before(tg->slice_end[rw], tg->slice_start[rw]));
> 
> [...]

Applied to for-7.5/block, thanks!

[1/1] blk-throttle: read jiffies once in throtl_trim_slice()
      commit: ef4a3c414cce816f38bc35d047ac435772217198

Best regards,
-- 
Jens Axboe



