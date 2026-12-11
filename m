Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972900;
	b=TeMKalIBf3KZVhRYNrSk3XcygzMYW14YRopYgPJXnIIykcNhO8FN8YfqQslgzd4LditB
	 YOmo9UI8DkqkyRFHy3y6YeUuywDInB/IwjtZUDyF5m/tlP1VMrbOVibMkt0A0j+sDEJzf
	 mIAK2hR+xIdxIIyKbqOHK1iPJ43DfiF9ca9fOC/Y03A8Bbb7PdBRmMHC66y4IWyM+ZtTF
	 +Z7T7pdlaiiel+CLAoOl7HQ0Z4q59g1x+3c7+Vvhq+zQkECzX02PMZ7Z/E1nf49BCeIlK
	 H3WP8E7hkwPp90ukpCGwGbhytv4NwjxKA81kOmitNNVHGQ9GRhxCIZA6JJ7NNFaI9Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972900;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=pxhIHa0jYNJjKpfeixu23WjEaMoIuegxMZ4hdUVyztrPxboDIvRN5T0mjL353iOM3whO
	 PpTMSE+sVdXhKQW1NO/M2UxYGD3rEklDP/yJjzj/LXLQtoY+uJUEA4F2F5G+Uif3SUk/h
	 ihCQUyAIhc65+PjFoA1PFfRZiPXvVPbdSA/j8LziCCnE5pyKk9BEdDNbJmqk+kLfJmFxp
	 pQ4JLgn58RRlFkf7RCljoVCwqNpiEgxJlkLdqOVsCbeVZOuBeVt9BNx5LfFBAeT2L6cAb
	 PfrZfIumS38OgOfCJM+FlFViPQX/QS5f1zwRUCUGA1J3/Ivi0JaxhdlDTNs3HQUSKSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEAA606A329;
	Fri, 11 Dec 2026 07:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EEAA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 099B968BEB; Fri, 11 Dec 2026 08:08:16 +0100 (CET)
Date: Fri, 11 Dec 2026 08:08:15 +0100
From: Christoph Hellwig <hch@lst.de>
To: Fengnan Chang <changfengnan@bytedance.com>
Cc: Tejun Heo <tj@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Josef Bacik <josef@toxicpanda.com>, Yu Kuai <yukuai@fygo.io>,
	Christian Brauner <brauner@kernel.org>,
	Nilay Shroff <nilay@linux.ibm.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	linux-block@vger.kernel.org, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] blk-cgroup: skip bio association until a
 non-root blkcg is created
Message-ID: <20261211070815.GA27516@lst.de>
References: <cover.1796907506.git.changfengnan@bytedance.com> <ade3533adc21df6770b8c0c3ef7c17c2160ac121.1796907506.git.changfengnan@bytedance.com>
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
In-Reply-To: <ade3533adc21df6770b8c0c3ef7c17c2160ac121.1796907506.git.changfengnan@bytedance.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

