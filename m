Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973090;
	b=Lh/T8WjYDz/eCKS6igor9ssuVV3u+nMgBfuZUAXTNYv+Smhi732XXVkaS2qYj0k7RP9G
	 QmZB6en2q05D1/d3TQB8keQHxyDw21c+rxSwAgs4zSPPi72C7AYID1bSRHoolZgPUaL8w
	 PeDahFvZ/p9hJFYooVWxt6+IVEXse5HRrAFE9hRshxQlsBtHLPUnYFEGVDRXYPvrtyRhk
	 w2J0adnz5BwkS0fbiO9w3ezz7g1q6JtHyKw5WOmFyV/XRZnX/hiXEHgaH+xwy1xvwxWM1
	 a0iiGRDesjzqBpHQr6Hr3GqR6vMZjtuNVdMl5djy4f+ZAcc7zNcY535tUg01NTHfJ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973090;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=HaNxgYN3ETzX4phFxO2yLUtBGxPi/ARLLE2jeURgZ3M=;
	b=QJii14LvJx8NXQXxoqXjwfN89bX9OEsljOkBOPbErrQ1IHyHTRkSUgieZiucKEeyrhod
	 dJuOIFlgC3QM+wYkga3bxdmbcz6bWgu42rb7uhxCewdeaRYY/SHehMSVPRWqtRmZxFo6a
	 RDVqShUAf8xvlIsmY45T5YX22FyWbmm8eimiKLIWvJn8EgABxiEozpViVVSf+myWvlLPF
	 Z7dAbN3f6AEHqzFkI1XkBK+2ndgCD3bUNoImdQ+nj5glyShWjkLtDo2SddKEGb5s436T1
	 srYXIxEOURhN+UeURZ9PVcP6P6N3KtHXT3BtPsbV7eqJgxIdnADpXZ3lkmhkZHz426w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EF6606A327;
	Fri, 11 Dec 2026 07:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3EF6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id DAB9868BEB; Fri, 11 Dec 2026 08:11:24 +0100 (CET)
Date: Fri, 11 Dec 2026 08:11:24 +0100
From: Christoph Hellwig <hch@lst.de>
To: Fengnan Chang <changfengnan@bytedance.com>
Cc: Tejun Heo <tj@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Josef Bacik <josef@toxicpanda.com>, Yu Kuai <yukuai@fygo.io>,
	Christoph Hellwig <hch@lst.de>,
	Christian Brauner <brauner@kernel.org>,
	Nilay Shroff <nilay@linux.ibm.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	linux-block@vger.kernel.org, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] block: check request adjacency before
 blk_rq_merge_ok()
Message-ID: <20261211071124.GD27516@lst.de>
References: <cover.1796907506.git.changfengnan@bytedance.com> <1f5451a45bf3f06626bce03025fe8afa0c7e3e6c.1796907506.git.changfengnan@bytedance.com>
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
In-Reply-To: <1f5451a45bf3f06626bce03025fe8afa0c7e3e6c.1796907506.git.changfengnan@bytedance.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

For now this looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

But I really wonder if we should find a way to merge blk_try_merge
and blk_rq_merge_ok to encode the sensible order eventually.

