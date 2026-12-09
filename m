Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781351;
	b=jaSX5Is7dzsODPqlrR5QE64XUEdhULFPzkfCxuplr3wUOKDaBS6kQ9MlwEjZDL2ZCYUd
	 z3HxnJtYFNih0EZi5ubABz9jEKHXNgOhbDe/lzUTFbgw0tt/QX7sNF96Pd8mY1jqZv05T
	 8cIVTpRr8uTaqVyYEsE7+Zg9cHrfoPAiKxSgUDDQ8jJ2dv/KTVXNFR7zYGoPLrTwvDu8C
	 PxSm4DCiv+UGsuy3X+hyfvEXYf9W63ieTMqDvVSXVOrGcw1eXswY+LKvBvMc1gefCfGjg
	 5Mw4N4ESBVo2wO4Zc6QusM1CdpIjZUkbGlF/qu/jCdWL4F3VZcV86o3JY+lsCH8RcKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781351;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=T09wNcIM8IMDpAcYc1btzPFsCvNJDypz/pFzv/EG02Q=;
	b=gfxPKmpl1vu4Jv2f38gb9k8RV3+O0d/b891c3ERfbkEjMg1eN/LdKwHROO4zAKThQXcG
	 FGEU30xW+X0wmEdxPe9zaDVCZ/Eba/RbdGTJJLzQQxrkgjRdg1N9r0o++FJXwqQGMeunU
	 M+iGqq2QuCrXCns24iCo4VpgrEHtXbMpTDfAT26T/dp2NZyk+kIq0zKNr0GP/hwvepWYd
	 +VMuajFMHyO388CeaIIPacVDJG+/8aBPpKUTiMwGd5VmtakRS0coRsGD9znhmcfcn5opd
	 FRXei8N6nMVA80zZ621SzaenSmZo5WCXr1t1Yzi34ilRwAK8aSi+UyP7eJHSF2+AmVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTBHoVaZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16726606A31D;
	Wed,  9 Dec 2026 01:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTBHoVaZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE1B91F0092B;
	Wed,  9 Dec 2026 01:55:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796781350;
	bh=T09wNcIM8IMDpAcYc1btzPFsCvNJDypz/pFzv/EG02Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WTBHoVaZg+XDZCtmbfwZ+r1xRQhbo6jqbGKV//q419jvQrDe8nPmjxVQrh2YbOSN0
	 aJRHPNfspWeIep0k6M4C14tlrzEWjo7DWGbF92lFh3GWhnMZIMM86U34OTfajX6NHC
	 qA6lk/6zzX6MCcMYVIWT3BTvDIwE0Hk3/b9qHbqns6ikHKIreXDJ0moj025NkTJjxV
	 Q06e+1SBM5JEV1011RHW1VvOkxEDAT3Mp6rR6GZbbEB2Zqnz+z57WRFlIJD4SxtHTl
	 Qy6pe9NfYaRhNpI3ulCCFzRLEZzsX6SXekHAkYdqodil1rEN88oOr204w2P9Exq3tp
	 S3r7Rd5URtYNw==
From: SJ Park <sj@kernel.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Harry Yoo <harry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
Date: Tue,  8 Dec 2026 17:55:36 -0800
Message-ID: <20261209015537.101700-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CAO9r8zMrJtYBUqETHexegfWPub+QWGFdCCvDxA4K5Ro4JpHO4A@mail.gmail.com>
References: 
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 8 Dec 2026 17:14:00 -0800 Yosry Ahmed <yosry@kernel.org> wrote:

> On Tue, Dec 8, 2026 at 5:13 PM SJ Park <sj@kernel.org> wrote:
[...]
> > I'm not yet a big fan of guard()
> 
> I am curious why that is?

Just because I was too layzy to learn the benefit of new things.  That's the
only reason why I'm not "yet" a "big" fan ;)

> 
> (Thanks for taking a look!)

You're welcome!


Thanks,
SJ

[...]
