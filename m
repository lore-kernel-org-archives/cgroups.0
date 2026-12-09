Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813923;
	b=vLomsLuMd8wyvmT57KH9mr1voZUE9RJOUfmUy/BbI7pIg+y+XI+/2sPL5vstlfbZMHsz
	 C0fMUfGS9Ku9NtdIUJqcQnlEYLgMwjksO92ypxeIljHgk9CwjF0UPL2c/Fvb7YFiq2Xcl
	 fSoEFLD6UmX2N6cKOlDKEAikdx6ycZXwB528LWHg9zvwWZNFP6V/CRi/gQdXnZ4COTDxC
	 j07xuj5K0M2+YBMa6LQs9Gn2mH/VfFZGrk7+S9yza+aKesmKpND+0WYcP61Ww/4HAHzRA
	 Iz3PVmxYLsIR2t+kMaZ+xDVn0Pk0mOuktKJWuqHtmBJ7pZAXB7Je6r2nKrH3WaguvXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Wxu1S5CmW3pUG5xgIrE8i1Yr1OmrYZ/oAxWlMdu1mI0=;
	b=dpF7WRoSVcWJ+yT9rFhWHRljGsSL6eg5V4gxIkZeazx6/Li3P3XJ+LLhCZc5g20jaZ+o
	 mXjzwvzY4juqaUfpMd7h8bhfY7stL19bU26RU9h4evbjkyrfvGCLnLILoF0NofHMj68ZG
	 muF4O2jl+IkLKMcaoUrboVfCmZobevEjN73DJCD1Uf0ZYkDnpwtVnULGO0vQ9Ls2m39w2
	 dPrTZcG/M7Eel2EFslgigRNfGNItSfsfAwXnAAb87Vb0Ep3DpyrPU+s51E8OWZ307JWnn
	 L0WtihsA4D4VC08jR61O+D/kXAbbLETRnmYVjl4azvgWly+lXELy257XfEEgYRr1RGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DK369jLV;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 370D2606A31D
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 10:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 370D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DK369jLV
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71ad047710aso474320eaf.3
        for <cgroups@vger.kernel.org>; Wed, 09 Dec 2026 02:58:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796813922; x=1797418722; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wxu1S5CmW3pUG5xgIrE8i1Yr1OmrYZ/oAxWlMdu1mI0=;
        b=DK369jLVJNDYOscbi/nqFDohBaZklF6CJqfYFl44WUPlem4SeySzJM1e+SUX63r6Ic
         opLZWu0JAiC9OVpyJ8HgwIWiTO5EIMgxFbPxJMScAkVpeEj6Dg9iAbsEfowIZI0OnuUy
         iCY2TU8D6oDUB2P0cAija92i9Dd0jiC9WGQEkhmre1TjaRls2Z6r241Y0WPOdeI65awL
         rVCXuLjWBN4/GCr6m3UhgAFp3SH1CkKFahlLZiruI7WivauOLkvGsCEFerMkS2KcSc+d
         LzuDjEKPtc97oaxu0NWAtip6phY9ddVdNOs1WQzKpsPpwhzpoJYzScUfqAhse7/ifxmw
         29Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813922; x=1797418722;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wxu1S5CmW3pUG5xgIrE8i1Yr1OmrYZ/oAxWlMdu1mI0=;
        b=kwmwHwfpgOIWkRX2CXOZF77C3tmEUdG7tmmwbJIB9QSBMGECAwehKx3rBoCDNzTBAp
         DeB1Y+reKUYatWnh0oj31sjLRBvmchHD9EshIS6webTX48V6Eny7/1Tu8g2bqW2oQtzm
         +Z5Hx3C8a0sdBiu5hM1uY721m+pvyz+ruRn3x/hFyodr+pWCRWg96++h5bjdK5baLJ2u
         erECWhtrlcmZtMTTWrIAxXrGbUVimqiG35FgI8qUZ3yFtKvThmVwZse6jvpGZ4t8um8t
         lgL4UUCwuWUgUcjimMiYfPh1t6JKZmoPB4cSkz3w7dUnnH+Q6QWiZrzBR1r8o8bLUOhn
         bBTQ==
X-Forwarded-Encrypted: i=1; AL+hErGuMeWr4L8e1wUa9m4dIYJgpIrKBiKtB1PkIAzgOHUseRQRm23L7eO0Ubs/EIEYLkEkDAiICMgC@vger.kernel.org
X-Gm-Message-State: APuU4Z+uOPv5eHDxYtgGYHlgwo+TYAkRoGMDmROsZBqeVSng/9tloLlB
	n5wGa6+oxA9FYnX8GVA+QRsF6EH80JG9dfOey3c811CNmL3+YMGOQLAf
X-Gm-Gg: AZFdTZdS68f+gjGRKvI2446PjQ2r24HvSmV32Kr8kjUcQfgC++fxMQOycFN8IhpGDTG
	rgl1qfqGMAMLsa327z77bRJLcTjaJKR+ODETHCQRbmbL0F5f/QBWfYxC8jZ5QRRNGvRZL71E3VU
	0JuuCxfb2ks5Tz83UeV+XiW5ygmo67OnWFRnc8GnMGmEiAa5qvknJ3JF7bNbfs+oXlVQaBjX4fL
	hCknSVBEPjNoqRWadE6QWMsjrW6Pd8YDfqqTINjxhk7mXc2BvW2+S8RjpwGh56ACpH32NBBHY5g
	JLwhT7+/KLYP2rj0MAbziu9QJQjPLkE9BtSb08CRL88KWF9v7gCjPWtVlbmn9BNAQCLJSNDrbcQ
	x6gHNFOIVSyU8FHPKHEiO1lzhr7NKlJhDqQkNd7PSLnw7w3EykH6ELWtunela4EJ4x+kDjrTjtL
	9pYfz6vjuopIGWoU2yq+8eQ2CLF0Qz7XCg1PMCo/xOGX7bdW5o1SHzD4ex+CvKA49C6+nz6cxlB
	FqB/0BgbGh1x8nSwwubLVxcsjsxPtn0bnkGr1mVMHevnai5goxQf6f9H8KFTmVq0IEJqZkzdpH9
	jFCL9JNp1GuWy3nYWPOFl/AgKjzD5ybCdaWa2BHgViTH06mxE6kOWzu9T0M=
X-Received: by 2002:a05:6820:83d1:10b0:71a:f35e:584c with SMTP id 006d021491bc7-71c29b8b99bmr1104017eaf.43.1796813922008;
        Wed, 09 Dec 2026 02:58:42 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:45::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ab4649fsm2062797eaf.2.2026.12.09.02.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:58:41 -0800 (PST)
Date: Wed, 9 Dec 2026 02:58:40 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] selftests/cgroup: wait for removed cgroups in
 test_kmem_memcg_deletion
Message-ID: <20261209105519.3155944-6-joshua.hahnjy@gmail.com>
References: <cover.1796765403.git.chris@chrisdown.name>
 <1472e6e838629cf2cb1241095d895e772c01fe54.1796765403.git.chris@chrisdown.name>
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
In-Reply-To: <1472e6e838629cf2cb1241095d895e772c01fe54.1796765403.git.chris@chrisdown.name>

On Tue, Dec 08, 2026 at 08:10:04PM -0500, Chris Down wrote:
> test_kmem_memcg_deletion removes 100 child cgroups and then expects
> memory.current of their parent to be within 64 pages per CPU of what
> memory.stat adds up to. That allows for the charge that each CPU caches
> for one cgroup. But rmdir() doesn't wait for a cgroup to go offline,
> which is when the charge cached for it is given back, and the last
> children go offline after the test has looked. In a guest with 2 CPUs I
> saw this leave more than 128 pages in multiple runs:
> 
>     not ok 2 test_kmem_memcg_deletion
 
It's always difficult to think of a good amount of time to wait in
userspace to monitor for kernel changes.

> With the rest of this series kmem pages no longer use up the charge that
> the charge stock holds for a cgroup, so even more of it is still there
> when the cgroup is removed. Then it failed quite regularly.
> 
> To fix this let's look again for up to 3 seconds before failing.

But 3 seconds sound good enough for me : -)
You probably already did test for this, but I was wondering if you still
saw any failures at all with this fix, but also with the remainder of
the series (I guess they are kind of competing forces?)

And also no Fixes: maybe makes sense since the problem doesn't seem too
frequent until the remainder of the patches in this series. 

LGTM! Thanks for fixing up the selftests too. Have a great day, Chris!
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> Signed-off-by: Chris Down <chris@chrisdown.name>
