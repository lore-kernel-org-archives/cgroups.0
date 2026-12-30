Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625580;
	b=h4yqEpugLKGyA6y3PnmDznUE90qedKdutL0tWXLYsaHq7BiBNesdRyecGMNH3rYQeCVW
	 3e1PaeL9G2OECvtJwr3Ixtb17YgZ0FnTgaz0zG4GlLTl/udZ5GPCuPQBiNGhNlUruGM6m
	 +ImdLn8P4eqhEgBEor1CZLSJAhqYCQLnevkT2fwdhjHh1En7sIjzyQEsp5f/NsGcIx1Xo
	 LnAeV6/sT2xmOqxPrZo9u8cz5fu6pJfQH7QwhPmsts03OSoXPZUJxJs7H52I+Ia+iseYA
	 XuzVSm9Sh5IXoN4dGCf61jgkgrQG6YpXsc2QxwQXUwsVsXlRuYidwNs+8obZghfJj6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+iqbUkyOyjqueIYapSfObFtzPJFKXNdA0CaFJJkTngI=;
	b=DqrbGSTySSIraJSLg1rsmMaq+zUuorTtybZgW7OONXxAhhIwAPgKOeigfwGg8V4JPL5q
	 wiKcUfFuM2tU8n+uOCXNUvwwxWuRsEjsgCeekm4Tv3aT6LGAfsmx3Jy4HFel5zeqwz35S
	 k0EFkclU2fQNX9+NmUQfBbSUj6aID4/h/+GwceSmtvTWi9fsPEiLm5Rq3nDrtO5NRCNyW
	 +iShatbjitjXPgPvoQ0t5Ge9sp5r3RctCrs0lEmsWV0XKqis72IxWJA6Dr33UxHEpoAc0
	 M6GkilpzqpU5EizGdTCtacL6mj6Gpwv6VjVH1IMUJeEayvVnXYWP7Pf06MqjJ6ofq2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=KhBnsArM;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A073606A335
	for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 10:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A073606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=KhBnsArM
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so5582755f8f.3
        for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 02:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798625579; x=1799230379; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+iqbUkyOyjqueIYapSfObFtzPJFKXNdA0CaFJJkTngI=;
        b=KhBnsArMRyf6ecSY10qkbDlDE1jONL7zpLsl2BCmDgdn5iVGzF27TL1jgo4vx/SmkS
         dkb/WlCfyveopi0/FcQ2T3LExXduSOLBEJIOGNszvveifAEkqzmfzRfbdIYm5Hbg0Dor
         Ia2UCCWxqo4uAOsRf85pG1kNlBWN2XxN69OoHySwKr2PD2IaAV+Bhh3wxeE0akXr7+Xb
         QTdaK0QtIXRRX2SWjPMXmZyCF26u9f9xgkb0NfqoColbJrRl7zmnJaZon2RBkYacUzsa
         itwWlR0bXU8BbiJatdbA2LcZ5a2LLSM2d3d4+vvAgfTsxeh1lAKMJjZVwffQZilCIcob
         MAqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798625579; x=1799230379;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+iqbUkyOyjqueIYapSfObFtzPJFKXNdA0CaFJJkTngI=;
        b=EWk49sYy1RKMz5YuzL95J4w24RrlvmdYQI7W8o+x9dO/xGejP46XbfnF0ZA9SrL3rN
         EsV71zdyiqMhK9VTvAldpaD6r0EWUYBenjHxq8nXhhO0WrBw6gTwSBH6iA3WjQCii0Yz
         wY+q0Ox1gkq3ikajj15ssAb257cUUdXzn6Tsu1F17k4SVNAn5g+q80ZCbq5ybFLLoyvC
         XFa0Dp99efv51WG5009XFQtCNaJOByY5P35qsGzLJaVGOxJ9mzS3Sj6rVoTYGoy7pksP
         nOz0I6eoRgppDi183iJGGZl3i2PZMufoXh2rhOTLgn55Kj5pC/DEcCeaiKux9n9WHf6j
         NvHA==
X-Forwarded-Encrypted: i=1; AL+hErEsndVwgSFjwl0N/D99Y8mFm+rCMBIko12ekT442DxRDvdF0EEcFY2tloOjVuZtMWc0ssVU3KAa@vger.kernel.org
X-Gm-Message-State: AB4q+uEyJkRf3LoI6Jagdh0ZPADtL0O137cHiMuUVy9fNrLB8ZHcdJsu
	2ygMYDYJ9ffiCm4rfJooX57C+NAHaEEqJRUQXeosSEOi0LmmTppDk1poaUSE/BKXpB4=
X-Gm-Gg: AZFdTZfEv0cliG1gvkjbuu6RaGOtlO5kBe1wmigPkBt/tCSAQRFmve/PmW1VVyNMQtf
	UgDvsrMMNJ5az/JB4rxQXOPNj3N6eCMZB09HWAfUp6WGvt36j7+LsgQEh20KMaOilevEr5/cKxS
	QtTgwCuMFzlDf05fjxp5YN596M6lhwUtXtv2gZ0qy0FHLuBvVKEdy7OzjxA7spqfEdxDhGkDCW/
	LUAyBQv5yQOaiICgvkXGSBdC9qorCkIP69mBmqF1cZ+C/yyOuxNB1Ibean8ptIKHTduWxj7qqKL
	sreH0dbT9CvpSWlBuqEnBp8lpkBfIzXJqNLJ2xljcS9+lKyc4Vu8B+zJ+SB4hden/vfg3SMi65c
	XgOygWh05pvScqYSpJuj55PcSvVhwWh0FJYuw5QdwE5VZWQRfjslp5YEtVMZoW2f22QdSC/xatY
	XtLvgy6tUO2KFzreAdiAk0DdeevNKsXJTujh/S12YUA1MFP9NrgA07jn1FWogZ8D8Wohu2eB7Gn
	ctB5housLpcJs3eJtdPtoVwUWrK4bhQ9kiayOF6sM0Wm7rYHtecxRo4X5vEkgtvT2wpXEKrw146
	4/y3h4PTcn4kIgSLA/aNS3zfCR1Lty9q9UH+as4J569KnMpuhJB+nsFUgBdesw==
X-Received: by 2002:a05:6000:41d3:b0:4ec:2bfa:c4b2 with SMTP id ffacd0b85a97d-4f005f071fdmr41354571f8f.24.1798625578793;
        Wed, 30 Dec 2026 02:12:58 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm64133900f8f.37.2026.12.30.02.12.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:12:58 -0800 (PST)
Date: Wed, 30 Dec 2026 11:12:57 +0100
From: Michal Hocko <mhocko@suse.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Robert Kolchmeyer <rkolchmeyer@google.com>, linux-mm@kvack.org,
	cgroups@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on 64K
 kernels after f735eebe55f8
Message-ID: <azTZKV97fZa93FeN@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <azOARAprF9M7BUnp@tiehlicka>
 <20261229123532.bd718769c9f2c443fb01e0f7@linux-foundation.org>
 <azTK3GA1F9AVwcYs@tiehlicka>
 <20261230020437.500495fe17cd3269d24bdbee@linux-foundation.org>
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
In-Reply-To: <20261230020437.500495fe17cd3269d24bdbee@linux-foundation.org>

On Wed 30-12-26 02:04:37, Andrew Morton wrote:
[...]
> > > I reproduced Robert's oom-killage and when looking for a minimal
> > > backportable fix I came up with the below patch.
> > 
> > Minimum backportable fix would be
> > MEMCG_CHARGE_BATCH to ((256U * 1024U) >> PAGE_SHIFT)
> > sugested by Robert.
> 
> The reason I didn't do this is that it's too global -
> MEMCG_CHARGE_BATCH has acquired a bunch of different uses.

Yes, but they were mostly tailored to the caching itself.

> On a 64k-page kernel this would also reduce the thresholds for
> flushing memcg statistics by a factor of 16, reduce the amount of
> reclaim attempted by high_work_func() by a factor of 16 and alter
> both the frequency and the calculation of memory.high throttling.

Yes, this is an example where flushing was tailored to the caching.
I cannot really tell what kind of effect splitting them would have.
So even if we want/need to separate those I would rather make those
change on top rathe than separate them right away.

> In particular, calculate_high_delay() does
> 
>         return penalty_jiffies * nr_pages / MEMCG_CHARGE_BATCH;
> 
> Some of these accidental changes might be desirable, but for a quickfix
> we should separate those out - changing only the charge caching is the
> more conservative backportable thing.
> 
> > Now making caching more dynamic is certainly a noble goal. It certainly
> > makes more sense to cache aggressively when we are far from the limit
> > and the limit is large. I would much rather wait for Joshua pcp move to
> > page_counter first though. If merged that will change things
> > considerably.
> 
> Agree.  I wasn't planning on getting into dynamic sizing.
> 
> I have a 3-patch series (2 are cc:stable, one kinda gratuitous), doing
> final (lol) testing at present.  I'll get these out rsn, promise.

Sorry, our emails crossed and I have already sent 3 patches to address
other feedback from your review.

> Geeze there are a lot of issues in there :( Every time I fix one, 2-3
> more pop up, many quite serious.  I have another 10-patch series which
> fixes ~8 of the ~16 issues I've found.  Again, rsn,

Yes, there are quite some tech dept lurking there. There is a big pile
of issues in memcg/memcg-v1 we are goging go through early next year.
-- 
Michal Hocko
SUSE Labs
