Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636742;
	b=B9eh7vVq6xJLAX0IW5dCO5ie4esvFGOAKHdpxaR24H2Nqb0LU91p1KhAAhT2Dt3zE+QR
	 7DwbZBoRKYvchOWceqLw38RII1v4rz/oFlMsiPwsh11RfklNEtfMX0lLz+BMKw2Wu07Nd
	 7dy6sN5XYK40fBD0EVkvOuotA377FFRs175hkR7cDN0yweBy9nyT5QGq0kDaI3T4tLZ1J
	 V9gZnP8/ggcr9jz740NN74Rum0u5G1H5Lul7TZMvsklIFUh12K5u2xfjYIyo+phQYFzig
	 9Gl2Yu5r/qJfRL/0UKfPzBtv2GDjM5Vs/9ulOHwOnyVTIVGJQzTSXxoohBHjQ2Qc+Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+555gAHwE4ANPG4T7MjGkY+eH9yB1s+m7lIoM1NYRkE=;
	b=DROMvPZIu1uPP/kf9I+5SswnAy2DKoX6hF9bEpjpMXCMPZ9QnsqTZcK6JgLZlZ9GgTc5
	 mIGc6LvjD5uj5Cfc4d7rAmeU0ZPDdUy3jAaB/Y3k7hUDxVbhCi+ytW5degt7tOw8E6U2I
	 hSpdvf+ZUmnc4MJTLqpflKrpTsJbQk5z9J8aNaVuqj0xj3MY3+zxZO/3wWgviKSyTPFiS
	 Tl4u1Q3/KU0Mbrkbj9hXaTTnfrx8f/YgPtglP+cAkGpUOlFcm2V9ceXjvH17DIIwEXaTB
	 YrKNZEJDYe2aGUGCGxe+m+kTIAHgqCHGo+9oAZGc4Lc6DY0kUbAm+YwI1zeNmD6ml0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Iz07Z7IN;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FD4606A335
	for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 13:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86FD4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Iz07Z7IN
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so47013985e9.1
        for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 05:19:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798636741; x=1799241541; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+555gAHwE4ANPG4T7MjGkY+eH9yB1s+m7lIoM1NYRkE=;
        b=Iz07Z7INFmfyLSvC7WTnuwl2p7Sko0b+DqmNbYWRXJp1j7701EVjmh4/amanR3Rame
         wLzbDsDb7EFdTzivqq3A6mB2VfrcoDb8hHxPKBRcCwiBar9sxZNhYkJQOC/ob/a2BTFq
         0zkA/TFOuuhBkBeZ8PmoLIIwmIBKnPtgvM75emGDmvCYlojWHKa+rIghaCFLEHEL3FXY
         UBYYwSTvig+gF6ueEgzTRLsWx7OrFpR9FXp3rqe8ZziqQm/KZtmWKow96aBCjRmzQPPd
         0+hlHs8Nf5k+bdKOKC85U8n5AbtOvAonO7j7AmXnJzh6kYOKQJCw4oo/xqqkwbcCJ0w0
         OJyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636741; x=1799241541;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+555gAHwE4ANPG4T7MjGkY+eH9yB1s+m7lIoM1NYRkE=;
        b=GbW6FHAaqobUNoQPZz49vcOaZKtNdDrIupJpzRzXEoB6yrT0NCuNDcKaiOC6h176ND
         YKxAyqqDLcpV81mjp1Iu/odshLsXQhA8t/LCR6YzNqSiVNtzfqmXECl3EQDiwYoRyFLn
         GhOHgcdVdRMuLV3Ve1L5ztETrFwZ7s3WPCpxct4H4TOHPI6r52TItE8SKQEkBN2SrIlD
         3eUbWkgSQM2cePb4lN+pz6hZPpaP3Bx7DdLLQaEiiHa1BNyaUTm1vzXoP0gMalRlaSLG
         bwfNIOScc8sPBHFBp6OCQCjPUDI31dWl5Ak7ljdsh1TuUS2Ah4uMTLvJvVcpYPi8XYNz
         S5tA==
X-Forwarded-Encrypted: i=1; AL+hErEh+6pX2S3dm/ZGdD4UIy9um9br34RFql8dqlWRdcDpuGoPQwOZm/dwy6DcUTo7QoxGj1Wyn7iv@vger.kernel.org
X-Gm-Message-State: AB4q+uHG3tTEjsewkn23dKZsYI5k0KR/0DwrtpedTD32EpU6KkehVJg/
	Jus8oX+vhfAncnv0JMfTlB/aVObJSh7suo+XAqTgfalUugOhLaHWgqDXrGsS0pX7pKI=
X-Gm-Gg: AZFdTZc2sGSf2zVXA1iMurLrar/Z/T7LTHalFtsqadv+bbECpnGIb8hm4ttSLPL0h3G
	Jt8cYWe9E8vmRYTYZe2nPPOTisSAO0lIcZQV09bl8xI2U36oXM+rtaXsg4kGHk6eFVJq9/LEcYy
	+qZPMRvUr1fjx4qtbq4crdV4PDt5gr7dR8fMqMbpbdm3yl9uYNYsVOFk9Cy6uip3vBL1YMryNqN
	3VLVZxJqmWJ4fT0aER1vtpBdrQSadj91ALYYnumnqxO+t7BoQn/rGC+jKWtFbqKegBDfLk+2qcf
	moRK7Zl7ycVxmjvBd6STHekVV0R1XurEdvLmzIROFFpMoWJThxoMXE/+S/xIihgdvZKeUetEj0j
	KPv9tRqqASKHl3HWmeAb7gUHBLjWGqp0OZriTLMDYs6fRfV5eDS4Je5eHFDuxXeGPQxiG8sEloV
	/a3UMlltKX01I8m+3B05jr4IY3hcHKT/zz4s9OpulmnrL5Bx0qn2JnBRcHXqV4j+DMZf4o33gCc
	qsWTRnNjF7PIZoXAXWQmomJ8YCpi0O1tgTpETfxsQAtt/oIPSbh4K5R4qHgW6zJ1jsojujV5atC
	o69+K28TiFmjO8qpT1PpqT6GH9DxNGgiWAuxlv4e3d7jLrVm4nqRO31oECXxDA==
X-Received: by 2002:a05:600c:468f:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bdcf8af11dmr432898125e9.19.1798636740858;
        Wed, 30 Dec 2026 05:19:00 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm838260235e9.3.2026.12.30.05.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:00 -0800 (PST)
Date: Wed, 30 Dec 2026 14:18:59 +0100
From: Michal Hocko <mhocko@suse.com>
To: Alassane Ndoye <aloutndoye.an@gmail.com>
Cc: akpm@linux-foundation.org, rientjes@google.com, shakeel.butt@linux.dev,
	hannes@cmpxchg.org, roman.gushchin@linux.dev, muchun.song@linux.dev,
	linux-mm@kvack.org, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mm, oom: throttle page fault retries after a failed
 charge
Message-ID: <azUEw5NZhLbVx9t8@tiehlicka>
References: <azTn6LM9GN9YkXrs@tiehlicka>
 <20261230113115.90043-1-aloutndoye.an@gmail.com>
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
In-Reply-To: <20261230113115.90043-1-aloutndoye.an@gmail.com>

On Wed 30-12-26 11:31:15, Alassane Ndoye wrote:
> On Wed 30-12-26 12:15:52, Michal Hocko wrote:
> > There is https://lore.kernel.org/all/20261202095450.296675-5-mhocko@kernel.org/
> > currently waiting to be merged later this release cycle.
> 
> Thanks, I missed that one.
> 
> > The real question is whether this represents any
> > sensible workload and thus whether this is really worth fixing.
> 
> Not that I know of. The Launchpad report is a manual setup. The closest
> I found is an old OpenShift bug [1], with conmon and runc both
> unkillable in a tiny pod. It was closed as NOTABUG.

OK, this is a useful information and leans towards wontfix here as well.

> The spinning does hurt other cgroups though. Time for a killable task in
> a different memcg to hit its 10M limit and get killed (median of 25,
> 2 CPU arm64 VM):
> 
>   no stuck tasks             7.5 ms
>   8 stuck tasks             52.2 ms
>   8 stuck tasks, patched    10.4 ms
> 
> Probably oom_lock contention, I haven't profiled it.
> 
> > All that being said I would rather move the sleep to out_of_memory to
> > catch all callers.
> 
> That would sleep under oom_lock. I gave it a try and the test above goes
> to 1107 ms, because OOM handling in every other memcg waits behind the
> sleeper. 9bfe5ded054b ("mm, oom: remove sleep from under oom_lock")
> removed something similar.
> 
> Sleeping in mem_cgroup_out_of_memory() after the unlock avoids that
> (8.3 ms), but the caller can still hold other locks, e.g. the inode lock
> for a shmem write.

You are right. That would have been a better option.

> I am also not sure the other callers need it. A tmpfs write() gets
> ENOMEM and a read() into an unpopulated buffer gets EFAULT, one oom event
> each, and that's it. Only the user #PF keeps retrying. So I would keep
> it in pagefault_out_of_memory(), unless I am missing a caller.

Valid point.

> > The warning is not particularly useful here. I think we should drop it
> 
> I can send a patch for that. It probably makes sense with or without the
> sleep?

Yes it does. Let's go with removal.

> > As already said I would leave this alone unless this is
> > a practical problem to solve.
> 
> Fair enough. If the impact on other cgroups doesn't justify it, I'll drop
> the throttling and only send the warning removal.
> 
> [1] https://bugzilla.redhat.com/show_bug.cgi?id=2002873
> 
> Thanks!
> Alassane

Thanks!

-- 
Michal Hocko
SUSE Labs
