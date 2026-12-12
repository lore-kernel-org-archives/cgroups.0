Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097195;
	b=Uu+7k6VqnEC1DIfyEfDbkHWwAUnqjnvvoRWtO9Sacvi6nTKcikDLTmMPQrGLiT2UIRes
	 72yRX0+rHUz2ZtEAGSpy+9KpUpX6SdfVlXTz6d63egg5YaniwrzjTAZLCD1MsWJ6Yd2Jk
	 UnTpZ2IledUWCjieq1geRk7blBiHElcrDWkUey3lqh6vA5t+LQTaXeU74m935WpwlA8uK
	 ua6S3awhYbBw+aTy5AFhqiLKYs04SuMz8qbYuVwiUX+NXrMks//XKswzMTzBR2QNfeUG3
	 doeLhlzx1dPDaOPxAC1+K01HzUaPkrAvn79s7Zy2Hb3lZR2nSzefr/6qJJSL2GfLg7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097195;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=UqqfFTDXrtgHF4iMuk1pVdelz2ZWJxxYvAT/uHWP+CU=;
	b=Y6qf+xx8ywae6EN0apXY16aRyyB64Yj/KyC9laxK4EYvPVqiFHAaA//EJcZYjJ1LjLjy
	 aBtr95H40ex8XoBLO3ZiNZxasQQ4jp5TycAkJCXtJSyw8IkRIOcFE9hVCz5J7MFcj+RzH
	 cdFVDlNkN2Ie0v3zmfE8+AnJpswN+LjTeL89jxqI9BgylMWZOjZsj2wL5lGulrNCQqGd7
	 BypAK87Yg7asLoHN1IoxjPF+2EbUfgLndVFrMs3G3T+ovvgu2HuEMbPuODJqSxmfssD6P
	 uHvZLND9Dt1RvDyTT/w0XR1h+WQX7Ejj4RGq5RRCn2GaCITzh91Vk7u9FgteTQLeWxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=be06+IuZ;
	arc=none smtp.remote-ip=198.54.127.65
Received: from out-zbxj-a65.jellyfish.systems (out-zbxj-a65.jellyfish.systems [198.54.127.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B488606A32D
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 17:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B488606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=be06+IuZ
Received: from [10.18.116.108] (unknown [151.145.76.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmtxF3g9Lz8sWP;
	Sat, 12 Dec 2026 17:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797097187;
	bh=UqqfFTDXrtgHF4iMuk1pVdelz2ZWJxxYvAT/uHWP+CU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=be06+IuZLv/mPnP5StMWiFXXbD5h9mf/gAr92rMviIJcLeikzYzpbXcHrHmFaixIS
	 jp3mWsxIx/bOH6d3xPwxzkzI/i6oH5+AB2bEoaf42ff4FaaLQ1uc1VaCDXwBd88hqV
	 V3J5dcVvgWgkVey2afGtBbIshOLSlYzRPus3lyTn69vgXpxaDzmcseNunCKAZroQWC
	 gIqfotEGRb9dUv5LBurAPAb3i5U8D+J4nCXbese2U1cdx/lDrgN6F9UwhFKlLwvO9i
	 ghHB7bUHFtNApmuEUU/0+A17wLY7YK+s9H3VeLP9nZ7xgYSwpDV0n3ZIzYdPoeB9dI
	 RY/F6W7qaOk7Q==
From: Tianyi Chen <hi@tychen.cc>
To: Tejun Heo <tj@kernel.org>, Josef Bacik <josef@toxicpanda.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Yu Kuai <yukuai@fygo.io>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Koutny <mkoutny@suse.com>, linux-block@vger.kernel.org,
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, hi@tychen.cc
Subject: Re: blk-throttle: does io.max bound metadata writes over time?
In-Reply-To: <20261201163652.467289-1-hi@tychen.cc>
References: <20261201163652.467289-1-hi@tychen.cc>
Date: Sun, 13 Dec 2026 02:39:31 +0900
Message-ID: <179709717143.803298.3902246217040384168@tychen.cc>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Envelope-From: hi@tychen.cc

> Does io.max have a long-term rate guarantee for metadata writes?

I tried one data write after a burst of fsyncs. Adding a 500 ms
pause cut the total time from 2.01 s to 0.55 s, including the pause.

On v7.4-rc6 (XFS on write-back virtio), one thread created and
fsynced 64 empty files, then did a 4 KiB O_DIRECT overwrite of a
separate, prewritten file. Each run used a fresh cgroup with
wiops=32 throughout.

Across three boots, pwrite() took 1.95-1.96 s right after the last
fsync() and 1.8-1.9 ms after the sleep. In both cases io.stat showed
64 writes after the fsyncs and 65 when pwrite() returned.

It looks like tg_update_slice() resets io_disp[WRITE] once the
slice expires with no writes queued. Is that where we expect the
payback for those metadata writes to stop?

Thanks,
Tianyi
