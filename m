Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320576;
	b=5XdPhM9J1T2H5PaLEhQMIx7Nai+2KXy464ZQJvrrkR5oPE4Y7eQzKljbo0G3AFF0ntBI
	 ZEdsSgLNIN9VD+To3q8dFo9eiX0PdVWRVVieRr3ColsswLWNtWFCxaHOCBjuvKUyrCU8s
	 5xebw4aJ3PuuROiDv+7fCw0iJ0nLMMJPCN7CU2lAfZQ5hyMO8pT5wbhfSCK3RI99qjrua
	 3xy7PbWSq1sS37awE24lqz1npOmH7Nsy5UWI3BbHUxhtzXfNEg1nYLJrUdIIXzg38WXe0
	 AO49ReUNgw6cGpKNn95aT3mbCm2oRCaYIx+BpD7hoiIID2aJ0TFSyeh5nlFszBdN0Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320576;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Envelope-From;
	bh=UhtLAygR0wC9fccKXcEZiyHZz5EAlVeWk+TAxNFen8Q=;
	b=2BnfPJYFT2C8TM4AUj0CF9YwvHt4AwfDmYzevPtAB/vZJocFpm012HjQT90pN1IPfPvD
	 yXg/FGywJ3oFmKcY6zWIjccFqE47Kag18EPPBSSgytjHV9fKOkDxZZgskpRRce2OydoXs
	 6s/t5WFtN6Fz9VjwMots61uKEoP7XmWnAxEyZK5XId1uCItppk7hdxqHkktxxNAbraRlH
	 nxig9m0wsHt8xPxXz+J++Kl6L+pKnIWdMktV6ZZmi1ZNVf9QCrSd7sqU+jbP9eKrceuUP
	 LnNlhCBF/SsUDXHp7aJNzZRwDJZ/SHLGIjl9cETC+1nIKLTmLsjrkS6M7nWsqzAJT6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=SWNXHeGt;
	arc=none smtp.remote-ip=198.54.127.165
Received: from out-2z4y-a165.jellyfish.systems (out-2z4y-a165.jellyfish.systems [198.54.127.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C34B4606A322
	for <cgroups@vger.kernel.org>; Tue, 15 Dec 2026 07:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C34B4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=SWNXHeGt
Received: from [10.18.116.108] (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jpTXg5J6sz2x98;
	Tue, 15 Dec 2026 07:42:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797320549;
	bh=UhtLAygR0wC9fccKXcEZiyHZz5EAlVeWk+TAxNFen8Q=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=SWNXHeGtbxgCeMEdsCRU3UvfRfJtq+LmChN3JM7V8Dth0uk/rwJn8HsmGOsR0LKew
	 L7QRuG3QNSWpxoHPgWsfm1++JwfusZ08l9wnhASKSWVxxH1BFNADDNkB5PTULmxbU8
	 dPaXZIan8rd0hpLtOc5Bc+FPnJ04PXn7nKHzfiyRnIFhCisVIjXKkdwQ10m7jOWU+o
	 SLtwl5/G8Bu5P3ankH7I6BG0OXa0jkchAq+H30vCAO4N6LI0XtCdIbce5D/KXZQoJf
	 yN3+UGqBSxG00U7ChbeH+YzQLgCVYGDnHYkvZidpoTWmb4hWIZlrYv4aZy3dXP6i2d
	 I3NT6Ggqbf9Hg==
From: Tianyi Chen <hi@tychen.cc>
To: Josef Bacik <josef@bacik.io>
Cc: Tejun Heo <tj@kernel.org>, Jens Axboe <axboe@kernel.dk>,
    Yu Kuai <yukuai@fygo.io>, Johannes Weiner <hannes@cmpxchg.org>,
    Michal Koutny <mkoutny@suse.com>, linux-block@vger.kernel.org,
    cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, hi@tychen.cc
Subject: Re: blk-throttle: does io.max bound metadata writes over time?
In-Reply-To: <1797253739.37b34fe219c12145@bacik.io>
References: <20261201163652.467289-1-hi@tychen.cc>
    <179709717143.803298.3902246217040384168@tychen.cc>
    <1797253739.37b34fe219c12145@bacik.io>
Date: Tue, 15 Dec 2026 16:42:26 +0900
Message-ID: <179732054642.271902.17200270240599676979@tychen.cc>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Envelope-From: hi@tychen.cc

> I don't think that's on purpose.  With wbps we extend the slice for as long
> as it takes to pay off what we let through, but with wiops
> tg_within_iops_limit() only adds 100ms or so.

Tried wbps too. Turns out a 500 ms nap buys me about 500 ms
with wbps, but nearly two seconds with wiops. :)

Worth extending the wiops slice to cover the excess too?
Happy to take a stab at it.

Thanks,
Tianyi
