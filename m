Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753359;
	b=p79zfuDmEnAdRCoszU7qLzmjTCc8tUtrIZvl/2smN0TDQaTSOdJBZ+nJjmLPGnj75v2X
	 hiuWqUg7DJbxo+4Od3/sO6yjhYV5mPtVvLFb9uqK5CiduNfh7vXqONspY9BubrNfXAAQc
	 95bCGzIiGhRSL5yF7Emm/1Rqn7X33PkKdUmbVBxhanS5bW+dJdXDDQ75+Gb5EwCK3luVO
	 n713v/+0AtwXWTDyBReBogAHvljZK/UkI9Fs125xCkmLUU/uA97enuyyvKt2E7vPLHids
	 JZDU+s/24CWkDNLm4xfwjf6KHEbE6sq67k3GNAc9CYvapSkXiEHCYq1F3RbHYEt8Q5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TLlpTvYb/nVL26dVmw3HItRA296MejoykbKB20FH36M=;
	b=o/EmoZEqdp4xy3Q6E9Kc2tvthGQuLaVnEw3Zi+5Adv+FxEsJvXo43rgn4lkzR+uaNXeT
	 cwap5VpG7lYo/TY3YkAc1QUDSJ+4IdJs9qq+8VVfuBN5O0ZoOosXb1BVQYza8VukRfa+k
	 qfneamynWoTZoMpueRY7WQzUqR/LAls1Pe+d44QrBga6BhXgPUVhsVVl6yW9eg8BSd0QW
	 IWIpx+npldElkmcvSr6pEK0GZtJZRmY1rSsDOC9fZyLEol7dUGc+QUAvilTokys+uV8wM
	 7zsALwl/kZ+qLpeFmwF13jah1LRbPmc+CJ2QMUyYLJ0D0yjmSt1d9Zc285s9JcqNhig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prO6Wkha;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06D8606A339
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 18:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F06D8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prO6Wkha
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso59572a91.0
        for <cgroups@vger.kernel.org>; Tue, 08 Dec 2026 10:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753358; x=1797358158; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TLlpTvYb/nVL26dVmw3HItRA296MejoykbKB20FH36M=;
        b=prO6WkhaYhwuhxMdVsoKrFUiL+1MNcLUzfwnDfj4m65n+Y2DXC/vu32SenXDyji2kZ
         jmmh+n/z4koA0H4CdqBYd7eEFVYQfK2u50RbVAeVGFW02P5sajoOTGHb9fiMjDCtt6Jy
         WYDyBnDDmCBYL4QIK6xvW6mXeXszh06o/I1Igp3XRKq2nfRRMUULtr+6d28UBavyskvO
         HVmKa58d/zBhObjkvYaqEAR3XpybpyVN3vSpWdZV0P8b3GK0B3cO9K4ICOk9VIhDNMcp
         zRY/oXDu69n+4IhICD/Yw+71I74svLXWWCv1M0TpUInbLGKB0gm/uwQN9bSIGlt3UCK6
         VZow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753358; x=1797358158;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TLlpTvYb/nVL26dVmw3HItRA296MejoykbKB20FH36M=;
        b=nazf+qggX/NWC1EmTeytx4jA02oTXSDBuqwFF5kjoPLlaLfw8aJ5r+QKRAJ6o+Gpcy
         iVRu+vNnbzNvIk0GqYmqVVXvQsA4wamE7+6sntIo0e1NTP/UTah+slQ/2/k6H2qbQ47E
         SEnB9Jd1yq5YD1g0mZ8oAOMbpK9yw9/1XdMdcOxAueoOPwO1a8OwkN5zMTOPRDDR0M/I
         j0wYJcZ02Ms6B+GUHvbiMMJ/G4FGekDnDAe7Q38q2UUm4Z9joyq6vOm1Nq0gWGXz+dWF
         bP0e3O3qgJFXRFcJPbzjAGbbtAgpkovrZhSlCHOpH2tf8sOvlT6u8kKbC2Mj0ZsJMZ7+
         AvDQ==
X-Forwarded-Encrypted: i=1; AL+hErFeh0KWcqeCJ1ancsywDCYpzt/mOS9mgfoc6FsvU05Ru78jnuP05f/GB2w9KKYkgGLEyGMcQ91S@vger.kernel.org
X-Gm-Message-State: AB4q+uElN5dmvV4K2lt0gSHapQn7u92QYuJKZKrgu9amJUvaTWjoM9pi
	4mne9Y4PBQj1vp20/HBBZppEAhAJohnYNG9cznt3fM78C6wVXKLn75KU
X-Gm-Gg: AZFdTZcy+1vOX73dlYt7zFIV8JejL3TL0G09v+FaRqNfUAZ+61Gtk4WUEiH2sFHZWId
	jnsBzUKPMn8YOseZFvYSYuLFzNm3USCKDaot9njJ+rJOAcajlve4IlFwQ4DI0dp/WWYpLJU1YgJ
	NieVK7+cd9tnkH2sSPg9QVfda/H0qZ9OssbBC72Umj6nRRlKrTDMfpnHq/QbPvXvIuKKsHIA5uC
	9zKFDERh+epgXvKoiHTVfW+6L1kxfAb8mqldctr3KZL85A6ARKDAEpyx1FySNMWkmcuwGOQ4KkI
	oYGKcPYBPe6cBp65YDXqA3sUSRMq0AcxbDj/DPHrLrh2BnmKBt+RfnXBMI/NfiRYAJf0yvEqcX6
	Us+L6clcl4PPjKpVFzClWbr8mnClR0urQtPbrwO+JMmi+eZCdRM5myJ9VIRLQ8b8XTCcZDCjMsc
	k0AqZDMp2/qcmNweY0Sah3MrAjjzIa5O51KW51CGDZUKBebCDZO1VXJPwCNPU9LoSsgsCgLOam1
	gT8EIKNLwlzpLxeEcP7r/cUeIWjMg0ChIl1leTJNOB716IQ6zq5un31LAWUsdPquBs3WEo4dUuA
	WaNql7zhazABVPqniOhzw/lbcYkOPmlVXUTzAahwJsJOgw6IYoSszSsO6BLk5+NblWAQrQ==
X-Received: by 2002:a17:90b:58c8:b0:3b7:e55b:c580 with SMTP id 98e67ed59e1d1-3b86f39c556mr248561a91.34.1796753358175;
        Tue, 08 Dec 2026 10:09:18 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b871789f04sm38786a91.3.2026.12.08.10.09.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:09:17 -0800 (PST)
Date: Wed, 9 Dec 2026 02:09:08 +0800
From: Kairui Song <ryncsn@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Barry Song <baohua@kernel.org>, "Harry Yoo (Meta)" <harry@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Meta kernel team <kernel-team@meta.com>, 
	Linux-MM <linux-mm@kvack.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, stable@vger.kernel.org, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-ID: <axezbfycwzxsFa87@KASONG-MC4>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
 <CAGsJ_4yLKOUsYWuDekqLVFcw9_W3BRqYYaXrwdvXM9UoABHi0g@mail.gmail.com>
 <20261207220721.d233851aaa3539032ef61eff@linux-foundation.org>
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
In-Reply-To: <20261207220721.d233851aaa3539032ef61eff@linux-foundation.org>

On Mon, Dec 07, 2026 at 10:07:21PM +0800, Andrew Morton wrote:
> On Tue, 8 Dec 2026 16:22:28 +1300 Barry Song <baohua@kernel.org> wrote:
> 
> > > ---
> > >
> > >
> > 
> > Hi Harry,
> > Out of curiosity, in what scenarios do we actually need to switch between
> > MGLRU and CLRU dynamically at runtime?
> > This has turned into quite a monster, with tons of corner cases.
> 
> Very good question.  Claude:
> 
> : You asked this in March [1] and so did Michal [2], in the thread for
> : a6a8c087dce0 ("mm/mglru: fix cgroup OOM during MGLRU state switching").
> : What I can find:
> : 
> : - Server fleets which can't reboot to change it.  Yafang said they are
> :   enabling MGLRU on Kubernetes production servers that way, and want to
> :   turn it off again where a workload gets worse [3][4].  Kairui said
> :   they keep a fix for the switch downstream, as a fallback in case
> :   MGLRU doesn't work well.

Honest, at least for Kubernetes, using MGLRU is just a terrible idea
until the FG series lands. We have disabled all MGLRU deployment for
public k8s services last year due to the workingset issue:

See some report from other third parts:
https://github.com/GoogleCloudPlatform/cluster-toolkit/pull/4255
https://github.com/kubernetes/kubernetes/issues/127844

Which I also described how FG fixes these issue in the cover letter.

Switching the LRU at runtime is usually a even worse idea... Basically
it shuffles the metrics and leave almost *every* folio and shadow in
a wrong hotness status or with malformed info.

So I hope we can patch it to a actually usable status and make it
usable by default before others :/

> : 
> : - Android.  init.rc writes /sys/kernel/mm/lru_gen/enabled whenever the
> :   persist.device_config.mglru_native.lru_gen_config property changes
> :   [5].  That is an experiment flag, so it happens on a running device.

And android don't switch it at runtime, right? I think Barry know more
about this.

> : - Distros which build MGLRU but leave it off.  openSUSE has
> :   CONFIG_LRU_GEN=y and CONFIG_LRU_GEN_ENABLED unset, so its users opt
> :   in through sysfs.  There is no boot parameter, so even "turn it on at
> :   boot" is a write to that file after the LRUs have pages on them.

Distros may tolerate it a bit more for desktop, but AFAIK users either
have it on or off, on boot.

> But this patch isn't only about the switch - it's also about a zone
> losing all its memory before the child is reparented.
> 
> That being said, the patch is quite a pain for my merging and
> scheduling plans and it seems to be churning around a bit so I'd like
> to pull it out of 7.4-rcX hotfixes and into the upcoming 7.5-rc1 merge
> window.

I'll send a FG v9 very shortly, based on Harry's v3 I think, (I've just
done the re-testing after rebase to v2 and just saw v3..). The
conflict is purely because of code shuffle. So Harry's fix comes
first I think? The conflict is still trivial.
