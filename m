Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721547;
	b=k/PO62I909OXK1yln6q/b/xf1KvOva8yHXJyvAC/IYufViGGSDO807SbKvSKGlOeP6Dz
	 dVwBoxPXWqaKISVfWruo3J+Gb1MJ9mxz7eL4jm1NF1svzFffwOPI+BM4mmz+l5GhlH5nU
	 m9J/BwrqauJSmo63RsAzpsn9rwn2JESTga5UNjEKOMAxZg97rI3Esz6p2Rlkznxi3AasN
	 s/xV6MR1HuPB+vyQRgsZ5gNJGPTl+Amd0qwoYNC/x6SYWT8QKJk27DKyjBeNKqch+CJom
	 E1G299fscvBdE744FnAnNry26xhDaXt+nykvd8dMmnQld8c3jzZJLE4T/7SVRISomsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721547;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=OpiOXA0je3a8abIfA9HwqN6nksMvHZcBQt+572/4VBM=;
	b=hiLQB0ft4agFbIR/YYe6bPO5yGcI4zMrcGU/o+atw6NWNJnd+w1nAErH3iv+q3JudAaz
	 7xW8IKABYh95H0JsPMAqk27TuN4dMFnEWzsfNTTgsNzsSbktVTN2VgQd+LAHJHDDiuhyU
	 kRnl+2WxX0qCyMNmHkMOFCJ8rJYkCqmwLubS/m+xpgAIua+OnXecfSVEChFj4dTWvKTBL
	 mspHLUCT751H+AzagMcAZykjDHEsXBI9qyJikiNvdu8RgfdxDxuVLO9AGOXkxPF8EWoDc
	 jIUTx+f8B8z4pJhUZc0VebVBU+OwmLX/U26HQUW44hXgw5O5VE0BXbpXYYdZjTdpqOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81A8606A31D;
	Tue,  8 Dec 2026 09:19:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A81A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 5BFD368CFE; Tue,  8 Dec 2026 10:19:03 +0100 (CET)
Date: Tue, 8 Dec 2026 10:19:03 +0100
From: Christoph Hellwig <hch@lst.de>
To: Fengnan <changfengnan@bytedance.com>
Cc: yukuai@fygo.io, Jens Axboe <axboe@kernel.dk>, Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>, linux-block@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	Christoph Hellwig <hch@lst.de>
Subject: Re: [PATCH 0/3] blk-cgroup: reduce the per-bio cost of BLK_CGROUP=y
Message-ID: <20261208091903.GB1809@lst.de>
References: <cover.1796614246.git.changfengnan@bytedance.com> <c847e709-7a5a-4661-b760-1cc920cf6628@fygo.io> <0709f9eb-d562-4825-9806-fcd1b5f709cf@bytedance.com>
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
In-Reply-To: <0709f9eb-d562-4825-9806-fcd1b5f709cf@bytedance.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 08, 2026 at 03:08:59PM +0800, Fengnan wrote:
> Patches 1 and 2 here conflict with v4.  If v4 goes in first, I can redo
> the fast path work on top of it.

I suspect we really want both of the series.  Maybe arrange between
the two of you how can do faster turn arounds to decide what goes first :)

