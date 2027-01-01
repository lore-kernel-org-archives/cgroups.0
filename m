Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786531;
	b=bE1XQF6tthZWs0Dlsiyg9dvqySJVhYWG6IdXYR2BXt1jPQnxJAwIKcOh+XvmUbE3g7P4
	 hHbYmjFWSV5D3fY+wdou+10VGCUTdmAz8IDmwzyHq333QcUe321GOEZsZgUo39PyCETmz
	 VZGvtJcDg/PdVpphWuNv8zHmgCesY+CdfxKKpppqtf2wfHN/8l/xDVKnYDWZPiJqVoqX2
	 vNrxRRnSJOB1D16xz98r3vV+YYctDvzMhGXOXj3mFxp5+GF2fZFWmEjyPd0mAuRov6pJO
	 VHr0Aze0KBWXIQEyMB+ZUjPtpo6BYowLSrwXS3itPoKp62yyBAjnl6aPL5Ba1fHx1/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=S9cDK27aW4rdRp2IoWeOsR6a1Xzb1qiLq2YPVwFVqPE=;
	b=THETTN0JcFGTUW7eSdzya/lmqUYfGnOXjzQsYxI2JIEyxU/AGnYqV3QniG7vvDARUlff
	 7PywgPOYiORVy3jfVFoRXidEKNJgGbXe882qqzPI7ifqaDzJgxilGq5cubQmk1T31qXwE
	 5LJeGj+F34NK7j800pLLp/DqrCn29KB8YltAGSUf32tp6AVA9eeVji52zWwGcuxME0dMb
	 wbe4W4w3+DpGip0yxcj524d+6CTg6zbtJWr2J9Vh5dwpiwmZ34Jde7Y/8tSgnvxJo6pmV
	 IbyAtYIh4ch/mef27HduABiEgPmnBbfyNeLJQwnHmsC3UwgGJv45z/16XD8J3s9I9xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syrytZ4y;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406D5606A31F
	for <cgroups@vger.kernel.org>; Fri,  1 Jan 2027 06:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 406D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syrytZ4y
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f7325b734cso9757715ad.0
        for <cgroups@vger.kernel.org>; Thu, 31 Dec 2026 22:55:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798786530; x=1799391330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S9cDK27aW4rdRp2IoWeOsR6a1Xzb1qiLq2YPVwFVqPE=;
        b=syrytZ4ywum1VU6pHv4svdIpcbWiOR4poqv01PtkhqAPuQh2Nn6w9cwGyzU50Yk4vw
         iHEky4mpz4yeYv69PSF8VNDGSoGujPCfQ1AO4v7f8nlYRQ+G9T57qwD80I2rjFzGQasg
         Qf1+TLPdPedSCwxAHMQ7T+JnSwQ+FVRYP4ZskAL8ELxyHcykvwc8ugt7l+CtQ8U9o8Jp
         LXNHEra1HWrU9Xlkf69m93X9AaXTrQJ5HHpAsrHsMUhzhtXhQcrm0wjSgn+Gbu5mOOo2
         QmcfQUWiOCZm9aYblee5Mt2rUBmaoq1ed+o/y03F7UfqKiZMuolYp+9G2beKeszinPJr
         QmEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798786530; x=1799391330;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S9cDK27aW4rdRp2IoWeOsR6a1Xzb1qiLq2YPVwFVqPE=;
        b=hk5G/Yj+UHgjdHVHWoYwjcnnRLIGLGo0tky0jPtWJDXjJWfo7XhDeKp4kgPPkISURF
         eOClW4tcTyZgPV7W8rPIyiRoMV6WIUz/UXUxkZuuG2jJ+LHqC6ts7fkT7W+/bELJtuu/
         Ih6QnzMa/4PhSAn897xp2e3YcyhYx7JDEHSGRiLGJ0nq2C6JYGfhlB6UQrRMYJOnwLmH
         t556P45JFOA9Bea+OiibyRI7UtfzyC7phs5Bx2oIX54CXneukd7gss+ufh9ltw+JuTP8
         /aOg5Zl4VLrHLzd1ei3JVTgyJZujgqBpBwuEDrdkRnrLaUe0NuwhD+TgWVYefPQxu4FR
         dTow==
X-Forwarded-Encrypted: i=1; AL+hErHMh8Ev5K7eVLbDYHU60IC7iXVUpRIQdyHzMs1JbiwSYaIIGzvax64RrmuwYDhClPtX4lsom5LP@vger.kernel.org
X-Gm-Message-State: AB4q+uE9+OXDaxgOek7JP9MmRm1aMN8Mi3UAvHsMZixnXbXL2EmgDcPu
	YIx7ga3yp/NXYEY7xUHzKOUjK2mSQxL9jWWY6w6Snd5lpD0cpgzDGjWo
X-Gm-Gg: AZFdTZfhsPXNE3o78Wp7S2Pl6yGfbtpVFUZoL75dEpI8qBPD4HoB0XHl/STZMk42Irr
	pbiMSwA2onVTi3w52THMrm6Sc3Qhe/DGtbLkiiOxPxCuAI0ddtLJJ2KXEEC3GuRWIoto1a8vi3c
	5lU4kJ+H3E3j5vKpSphaBvuRYkCoPPElLKC+xWXOTaVX6XansOGZxWwFnGNfrMuKSSqNkVxiZiP
	ewXohr//NaSIHehFPMzK0cgqzuB5ADGiS1RG/2OuSGuf9nHVWYhRVqJYcrDN0Dmp9kMXyX0jzmH
	2Xj/IydPEJ0i2tpfR6kYGVZHiljOOCd2Zaekntx/f7HPgu0Qw+FXWyKZWITPNsNt1Ivw1q2PdA8
	ffh9aBSt2WTn5MtetYXuUQ7d3WDWbyQpeVBov7GbOwhDEA1DLqX8PdaLgL3d8Jof7xzT0rugXfB
	tagivy/mGn2V1vLY5fhM+AlEkxyguefeHBQArT3a9kOeVgj9B6B5KZtK0L/ss3agXRtnNVQUIpt
	BUrm+LHsycO144dmGpcni5JR2zoq2WbS9B6h43s6ugehACd6S0YIg6/aW+jZ/Ri1z2c4xXaSDjS
	YkMNSjsyEYmCzHdIIqBFJeeJcxS++HLA0C1PlGXFonlDeEJIqqlMVpLi+v1A1KakURTnA7+69Ry
	ury/cLLZw+g8/Ep+1vOQg9w==
X-Received: by 2002:a17:902:ef4e:b0:2f7:2cbc:754e with SMTP id d9443c01a7336-2f77233b52fmr409274365ad.3.1798786530550;
        Thu, 31 Dec 2026 22:55:30 -0800 (PST)
Received: from [192.168.29.105] ([49.36.209.215])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f8a62b0abcsm24598095ad.55.2026.12.31.22.55.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 22:55:30 -0800 (PST)
Message-ID: <79f3801f-cdde-4044-8209-095d953439e7@gmail.com>
Date: Fri, 1 Jan 2027 12:25:24 +0530
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: sashiko-reviews@lists.linux.dev, nat@pixelcluster.dev, dev@lankhorst.se,
 mripard@kernel.org
Cc: dri-devel@lists.freedesktop.org, cgroups@vger.kernel.org, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com
References: <sashiko-outbox-294534@kernel.org>
Subject: Re: [PATCH] cgroup/dmem: Respect protection if only the root cgroup
 is shared
Content-Language: en-US
From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
In-Reply-To: <sashiko-outbox-294534@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> Does removing this early return introduce a full root CSS tree walk per
> buffer object during TTM eviction?

It brings it back. Before 3d33e9c726d6, limit_pool was NULL if no limit
was hit, and the walk started at the root as well.

> Since page_counter_calculate_protection() only depends on counter and
> counter->parent, walking just the pool_parent() ancestor chain from
> limit_pool down to test_pool would avoid both the full tree scan and the
> unrelated cacheline writes.

Yes, I have a separate patch which does that and doesn't write emin and
elow. I'd keep this one small for stable.

I also tested this patch with dmem.low instead of dmem.min. On v7.4, 51M
and 60M of 307M are left in two runs, with the patch all 307M.

Rahul
