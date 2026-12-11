Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972952;
	b=b1jcmRRXMNni2rVLI2v7/X8cnU1LFWGvzCbp1RWKHpV2iXhWM1dSN+cDb14x0Il2yQX8
	 mHblju6cnEHuOj1kMx7gSuekSzmPJCBxUNwzS+Utv2g4rJA8bHDgkIDp46uJ3NdB5Q5Yx
	 B2zcLh3kNipE5t8uiC+VfGsX2ZWm6o4MAgU0eINvpY4099+pGc3EutRGFQiGDIDKAgTd0
	 /eVppqR/r8DMFbHuwQnoqE+WguGeaHQqWFCFT51xRlMASU37aKI7Q98mvozTgSlQsW5r7
	 D/kkoBJSUCDGy6BHwN+7/brQyNguQw8/2P2QB5sBdbzfH/vpQ/pOSUE2RuxEXAk8N6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972952;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=hFfRlb+sTNPF4sZ6XGHH9+GE0BcqFx/6B8rcd1p05FU=;
	b=q+4itq2kzVbehQnPoSfroWiQCblb6c5k4Sx4UNOlN/nCyRgTbrE7MjdgBsdcUaSRUfo2
	 7LrD/XdAnkj+vug1rTyUhHS4jXzc4D3C5Tn++JHy2xQLZ8GpEp5FFYCQM2/kbVV8SKhaB
	 W53k/HCp2hrVcyzl08goZmhSwxg3wRoZKhg+IFjIdxU55OAD3uvaXP/vZqrpI+dqZcdli
	 HfvWMByMQJ1JeDBi4FnSPGdOGXeTmj/gdput52h2OeyqUhwIqPQ/iI+rU4xVONddRZocc
	 cE+ul9bYrCFP7kMZi9OYSLpC8hDnaQSOUNU4DqatOoqRfWAsGhhwYIrIqnwckl5vwrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C148606A339;
	Fri, 11 Dec 2026 07:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C148606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 47B3D68BEB; Fri, 11 Dec 2026 08:09:08 +0100 (CET)
Date: Fri, 11 Dec 2026 08:09:08 +0100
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
Subject: Re: [PATCH v2 3/4] blk-cgroup: update the blkg lookup hint from
 the I/O path
Message-ID: <20261211070908.GC27516@lst.de>
References: <cover.1796907506.git.changfengnan@bytedance.com> <83cc6207df649073b0bba8d10c7d641c6bc25f6e.1796907506.git.changfengnan@bytedance.com>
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
In-Reply-To: <83cc6207df649073b0bba8d10c7d641c6bc25f6e.1796907506.git.changfengnan@bytedance.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

This probably goes away with the next series, but for now this looks
good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

