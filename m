Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972921;
	b=44ozwnnHzBBN/l2DzbtmaE+IfJdfC9aE4JfXkOfNRCijN7atzOe8Q5GeExxkEE6HzzJ6
	 SjaF3r/6ilt2DshKg/G10WAxYA5IU9eURu8HMmuhp+D8lXgQjI6DjYwdUZ8eCPz8mNWX4
	 UzNbrY0t2a2tMLno9GCLnbGGh17vysQ68C+0Mg07D/z3LtU4R/2icOO5iVhHp6crNNXt4
	 uBlW0FniIeM/x6fMtL3w2gGg5yHuD7qyCfORc2JiiwFeJuW8Y70fSR3+tnXcAOj4O8k/t
	 WZPxII+YFuq2nQweswlg6mI5Lq+xhcQ+KWcZVmBe4/ylChBc8dqKeeME0KwegBDUzDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972921;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=ubZIqI3QCABEp27f3Md6hAnEXLV84YpSd3MvbPQ18hNFrWLhU4evtRzQA51+Akk1pmtK
	 RzX4L8wMGNT9hTKv/Pd1K0ck/U/loDyCyVYjo3zX07BfYT/KLXucHArgyh9woKyQ8dqfU
	 2MQ1LkP22oAiHrVhr4ujUuAt5tg2kzKsTo+dbWJIczXdMv2GhIxmA0SibzxeDODuDEvta
	 XZW3Nyr13USSnSaWYusHE34iFsmMwWjuC5sHnkZggcb9EN9PWNmP528+hJoaNesczply0
	 ZSLcrlWezj5/vK7vPltn6nB3ittwukJbAnrwmbQL/Jm3ldFnwMn5cqd27CGp4cHxu8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4773606B58F;
	Fri, 11 Dec 2026 07:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4773606B58F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 2AF7B68BEB; Fri, 11 Dec 2026 08:08:37 +0100 (CET)
Date: Fri, 11 Dec 2026 08:08:36 +0100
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
Subject: Re: [PATCH v2 2/4] blk-cgroup: unify bio blkg lookup into a single
 RCU path
Message-ID: <20261211070836.GB27516@lst.de>
References: <cover.1796907506.git.changfengnan@bytedance.com> <e70bee24534d3ee5a0ae4b19db72e8cf8ba03ea5.1796907506.git.changfengnan@bytedance.com>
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
In-Reply-To: <e70bee24534d3ee5a0ae4b19db72e8cf8ba03ea5.1796907506.git.changfengnan@bytedance.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

