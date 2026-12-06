Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596577;
	b=swEUdK09Dv/rZwPbJuPrfirFfAcZvTIhCIJfLW/IVGcQ25WyrnvHKq5PRKA/NRe8/YZW
	 PJdbROzjtJ8SWIS2OvPt/nShioselCAYPviue2/k1OzEGxli9b/8VocsPPgnJDtQLBTZP
	 KM1hp9vVRbhgPxcLeFQ8ZVuq628RqlamGdjTLi/9sGwJ+DJfDsEkqATRZHNWJuzdk/QBi
	 1yRKJaD7XTBRLxbk1WtY9Cna9+9Wb6qdFMtgZe5QMS+coLC+nc08WOj+G9C2n3NzkFxjT
	 X5KjG8SNyi5gGDDwrWL7qfGl57aWqnoNcir20xz6GWFWdwnnJ58TXdyac1VjlVgH5nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=VL2X69OTlF5svx2vq1qkJfkGOGCOleEbZUnfPlXzQpM=;
	b=dzlEx0nXf/7Kv5DcQ8LPrEQDIUPGC4koZjrYbZeuNkkKzjQvbonHUJmkX2+c9u7LMqkI
	 4aHq2k+NFfGyt31PYCINuTXkDOv/V2sb+L3h7HUD9N1pFj2vjipeQpuBDbNdUzaZZtOqL
	 5p3fwsM0xBXI3lrgrZyTpYBsSFeIO3WSLuahc0DSJQSf9v1rMyFQMS3voPaywZOsUPuSq
	 4ZGQFzraXjnLNCwGHBnkriKVHyfEnIp9/l4Xq39hS/2Fga3qX7Z3dAt0w684GBtnuUL/b
	 Ku+skOUxEpLQgh5Y+helHfMKEPKp+7aEsJJOfNWI5dTuIyhb/wzgmN5FinirTsfsYnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=kaERhE+W;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ECA4606A321
	for <cgroups@vger.kernel.org>; Sun,  6 Dec 2026 22:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ECA4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=kaERhE+W
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4fb5d96b3so35371627b3.1
        for <cgroups@vger.kernel.org>; Sun, 06 Dec 2026 14:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796596576; x=1797201376; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VL2X69OTlF5svx2vq1qkJfkGOGCOleEbZUnfPlXzQpM=;
        b=kaERhE+W8AIkA+VmSBOcA9oJzfXcVkzZYw3vtnBsHwT2aNUQZ4xufwANa2Em5lHM0h
         hPDvm0fAn/cumMoFvLSsLZzal7Rsi2N3g+9zPvlZNMbxmKZ87BvsrrsGH6CW4Dlfm8tv
         WvIxBmaYS3/Cj5dqNefmSS3QYmFLmIPhl/SJk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596576; x=1797201376;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VL2X69OTlF5svx2vq1qkJfkGOGCOleEbZUnfPlXzQpM=;
        b=1yuw/AW28tkSk2QfCGyofoDl76h5fL8jJqPwF2zvtmhhUK2qJSw37Nd6jeGzD32TjD
         SXorMCHDk2KkOfqcW6tf9rqDBSDNNeWW/JdiuY9tC2yAMJoMcU0vwipvME1vbxneKtOE
         fSN3l660YQfgbcnZ+o6eMGoX2vzJO7KIArZvoV8hqHxncN12AEcvCAXsYxSetnNUDrEr
         uV6azQn4UZi0D/9dTLaAgh1NynFwDbW8blktUawXFMkrSh9WZJzn/vSjyvPmf2uPAnee
         N2ClE98pEHt8Im6sooVfy0CSqT1If+CBrAA3xmcW4KD4TXrA+PGALIE15WoAxeCFZq4G
         KtGg==
X-Forwarded-Encrypted: i=1; AL+hErFmfckEl0647gLI2H7Pzk7Du/LcwnXwUQj1DWk33qfZnqCUU9w/AF3+5hmTojwwWdZ2QY56Xxvd@vger.kernel.org
X-Gm-Message-State: AB4q+uEPoB1QRwHhUDrG/3YNlvDtAtVJIHH+xs36v1LuJgVKZeBKw+ih
	rVgZo4MmTZkLvW4UdXsftwn82BWhPHMVzcRAmvC+aJke0Bwn6PoqYk6meHfTxmKCEyQ=
X-Gm-Gg: AZFdTZfPPuJcQhHGQ6Ubun/iyshRhb6LRqHXL5nmaypLCe6YimepVnziBaJoIuS68Bd
	cOZoEM5FFXtdZrxqZYiY4QaW8ipWmnSxo8VOl1IjkGA7j99C7Cg/eHYAsADDR7j9XeGtrwmk4YJ
	u5IWYg52VIooYVIAhhMTcn8gKE2e4RParZZ0uhR14KFlwNy2hY9j/phryLrSoDKy8zJI8xrrSbI
	cmVQK4m0x63ekwH0Fq6FlFXwMrCaC2PXuiF19qRCj77uvRgp7uu8aqbp9ws1Yv91OPVMBkl7+Mq
	resk9T70prxR4LT5RIDr5K41rcDvuwukiYVB7jdp2KnfHnyw6Yf1S+YGnXMqiFjb/Lb8cw+omUI
	Wzdg/AUHcH15LYMD68ZRIrBCWf9qcfkCYv+0YgGyUGmKYQMzZ9JZhsZW6z/N2RKRdulN83DTYKe
	rdFfrGIoUP9NtRnKIkjFbNsGx4008Z3+hia4i7Ift8kvwB4Q+3xe8NGbxH9y9qqPpoPIkNa4j9i
	BKPkO2KFMQq81vpd3ZWcuV3e5M2vsJS3hAHgMx0uiwRRn7bjCvUZex+L+ULgiPo+tomAcOzKSPt
	5vYAqmJuPzJeMp6WHIEhvtC2K0rpuUuca78IlT7k5rEK8G3TFHJm6KR2qsU6iw2FmtWS+B99i6E
	F3ujPLrzV7L+L0zXzKYR9ZfXJ0iNBu/Uu4FvyitK+e1BXBhIakiN5akjHHaQpex/Xr2tMEWkTxz
	tX7truBM8fu47F/K8a4pwK0ubmaKn7ar8JlAAz0/38aFZMUgDYRSFdXdWjfPXzHiQJSQLbD9eQr
	+PVXumLcHRkmK5CfFKr7/uC
X-Received: by 2002:a05:690c:6187:b0:8b5:635b:51e8 with SMTP id 00721157ae682-8b660630945mr32931117b3.9.1796596576250;
        Sun, 06 Dec 2026 14:36:16 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d846besm38002947b3.25.2026.12.06.14.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:36:14 -0800 (PST)
Date: Sun, 06 Dec 2026 14:36:12 -0800
From: Chris Down <chris@chrisdown.name>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>, zhangjiao2@cmss.chinamobile.com,
	Alireza Asgari <alireza@asgari.net>, cgroups@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, Hui Zhu <zhuhui@kylinos.cn>
Subject: Re: [PATCH v2 0/2] mm: memcg: fix memory.high allocator throttling
In-Reply-To: <cover.1796367145.git.zhuhui@kylinos.cn>
References: <cover.1796367145.git.zhuhui@kylinos.cn>
Message-ID: <axXjXH3LHF_gpCIW@chrisdown.name>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Hui,

Thanks for reworking this, v2 looks good to me.

Reviewed-by: Chris Down <chris@chrisdown.name>
