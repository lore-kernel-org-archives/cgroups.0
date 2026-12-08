Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769613;
	b=OU/9n/j1K+4Dpm9AtKi3gwZRecaUccTTLTEDzxHqKcKAkJuc1JDS3rtkPjDKouIMHBqW
	 PMc9PsbS7MZt6Om65Sgcd9IWrZBoKWcljFgaRt3FqiTqoWrba3wQjDvvD+y22XEFO/K1L
	 oYJMk4UDWYdUC7FzAwrU5axdDMSibSY5PfwaEdE8BFL3oR/gP2mRw15Y3aK5y1UpUwbR9
	 EUnG55ZFRsOvipu/pnoIAV5mOlb1oWdCSu3njXUx8lk5o4pzlX41+x983ZVaF7tVOEF45
	 mT/Fg2vGhAbGBs4LWBk+8K2SuOTeIGABZJJOO7uAUU5WQmE9qHHaenBCDJw3w6O5DYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769613;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JJanO+dl6K5RwAq0xoV/8Azk5727xIM1MrZClKuhaQA=;
	b=jQGP71MWls2aEvJC2xhaIDf+zJFolG3vOczzR8RTH19g478ybLoa/TfVMsi1LAS/nM1u
	 V0AZzIV4ADxyZHknMSVSUFXEkicC2otr1+Ffob0T+Y+wBaQWguVBZ2DiGE4G+1E4hPpgC
	 6LyRYe85ct/RcpGxV14sBGRXTZZ/xanoZIv1kb6ltJUtQC/O8DoawcvGHkUPTFAd8eevr
	 75cv1MV3dvi6wVLSEgnWOzCfuDi32xuZcREZBbEdcfsmysjOdeOlBF/fTGSWiOjgxmkVO
	 apT5jSgHXb2MUU96bWFZMq6tGCn8U4luv8JxT8EzwGMAZUVE88d79Usg/KUj7o97Qiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PG6MYR3D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 054EF606A31D;
	Tue,  8 Dec 2026 22:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PG6MYR3D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 190021F00936;
	Tue,  8 Dec 2026 22:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796769612;
	bh=JJanO+dl6K5RwAq0xoV/8Azk5727xIM1MrZClKuhaQA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PG6MYR3DSGxaYV+ZkeRR4PPGi/VxEuACRndUOy8yvLeq9u0kNNtPJzjBbUTVDp8jl
	 OTySWNiUVr+/BrxpolaZhVGAjCoz8Ct0nlJ1x4qYAmMijLtTmMaza18goz1lJFcm/5
	 urVjfn0FXamEVIo4+VSit7tTva4/mhgPAZqkH+cSg4z9grmfTUKVtDdu36HEPSqwza
	 bzDDcn3ow3c4wPXXAM7Hkq62FR4VZ7jZB27tAfq7wkY7cJmT1VV3624HK2r9IrAc+U
	 viQzzMbxhO0CrPvMo9ZFX1/Sn3iZUJM17xJaiKuDXVVI8bKO51So2hxAfLHV7wAVvW
	 iotcbYaxPioqw==
Date: Tue, 8 Dec 2026 22:40:10 +0000
From: Harry Yoo <harry@kernel.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Nhat Pham <nphamcs@gmail.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
Message-ID: <axiHINAQY_7wYyiz@thinkstation>
References: <20261208222554.1468689-1-yosry@kernel.org>
 <20261208222554.1468689-2-yosry@kernel.org>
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
In-Reply-To: <20261208222554.1468689-2-yosry@kernel.org>

On Tue, Dec 08, 2026 at 10:25:54PM +0000, Yosry Ahmed wrote:
> A couple of callers of memcg_zswap_writeback_enabled() hold the RCU read
> lock only across the call just to pass in folio_memcg() safely, which
> leads to annoying to read error paths.
> 
> Add a folio_*() helper that takes in a folio and takes care of holding
> the RCU read lock.
> 
> No functional change intended.
> 
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon
