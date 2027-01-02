Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798901495;
	b=YNsHzbmV5NmjuNA0TupOjM1Blmz6eG2WduVBE5nnbvqQavwgz6Bxcmg9p39IW2ozyQuG
	 tJv7LP0pByrtUV+eAUuSxIcGvs3n/8n2EQ/Y7YbHMx6cqw3AnMyaRA1n26fQg7kY0Cgi+
	 tSUuSwF2rr7Q/YK6FPK73CPSJ6BJ9xFVS9NJsaKxT/70RZ8FOUU8Pw/Ox9HwfoEDYGgY9
	 zGJC03v/ULOufD4UV7nJ/CfOW/cUb0AaZZBjtswlozvpZ0FJ+1EwOzGnzfmJ3+2Hrdoc5
	 nHu3PI9bT4wjF+/CW57cpZKRep3ygDhcsK2cLBjbGCix9f0LbHC22QCT45eYAYkCusQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798901495;
	h=DMARC-Filter:DKIM-Signature:Cc:Mime-Version:X-Original-From:
	 X-Lms-Return-Path:From:Subject:User-Agent:Content-Type:References:
	 Message-Id:Content-Transfer-Encoding:In-Reply-To:To:Date;
	bh=i6s7AL8AdQT6IA0t4VAvCXsTisYwg0Wloq9U0z2TYd0=;
	b=D2KE60N/5KICKK7I0+8X1qytzCZBBgcsu5eWsNLyyj2BIk8Symc+Aza+Fid9fNVgUn95
	 MA83vF2OWgeo+pnVODLrX9OMd430NtbgZ+SBLIX7soMd/dxxGC19vFwSi7Fn7xmYJDVIo
	 lAK87TK1RyPbjxxTTUEQnfLPsHZ7tqM8ZMJf9z19a1dJTXd5SJ1OruFXGhA6GsE1nf/+A
	 yZAggUz24sbyJGvT+vec3hG6hTJ7ahZpx2uYXCJm3MI+jB0SEaxMFlhL0UYK3O2Vl1QUW
	 6IG/QpNpUAtZe8xtH9IzvkKUq+tz4ndKeCMOoIKFgO5+Bj1RDKxvUqFCGHcH0Ee8b9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=LHMpu4+L;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C220606A683
	for <cgroups@vger.kernel.org>; Sat,  2 Jan 2027 14:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C220606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=LHMpu4+L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798901489; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=i6s7AL8AdQT6IA0t4VAvCXsTisYwg0Wloq9U0z2TYd0=;
 b=LHMpu4+L8DKRXjHG6FxPNZrF2KoVou35Y1Xgryd1ufKUkT1tllnRx2ySDwkQbApqnzK1Tc
 H5PYoEgKk94+2288bu5VHnexFhJPzAvY/CJCNXmeZVXeUSfqRgX5Cq/8sTzHkHlueg696T
 6vP5we/iwx8v65AXmIRZLCMNStjPZHf8+K8QOAbOWBN48gdePF4WvgaOQ8otipfQm1RSvN
 6gKFRuQR8lgOqVfEDcHdagwQYkbJRDCT/DvBVw9D27vKJbB7J9qk1ht8y+e/U3PUWi7KPh
 Kpyzl6lFH3R6jZlir+jQ7QPPoBnipfaKBXfIrZ95fIFEWzBURqKiKQMPRN4Fow==
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <cgroups@vger.kernel.org>, <bpf@vger.kernel.org>, 
	<oe-kbuild-all@lists.linux.dev>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
X-Lms-Return-Path: <lba+26b390eef+ccee98+vger.kernel.org+zhouchuyi@bytedance.com>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Subject: Re: [PATCH v3 4/5] cgroup/rstat: Use per-CPU locks to build flush lists (fwd)
User-Agent: Mozilla Thunderbird
Content-Type: text/plain; charset=UTF-8
References: <b7e9c5ac-2d23-4aac-cfd3-214edd5893a6@inria.fr>
Message-Id: <43299cd3-5b1d-4336-9d4b-3c2ccd156264@bytedance.com>
Content-Transfer-Encoding: 7bit
In-Reply-To: <b7e9c5ac-2d23-4aac-cfd3-214edd5893a6@inria.fr>
To: "Julia Lawall" <julia.lawall@inria.fr>, <tj@kernel.org>, 
	<hannes@cmpxchg.org>, <mkoutny@suse.com>
Date: Sat, 2 Jan 2027 22:51:08 +0800

On 2027-01-02 6:17 p.m., Julia Lawall wrote:
> Using __must_hold lets clang check callers.
> 
> julia
> 
> ---------- Forwarded message ----------
> Date: Sat, 2 Jan 2027 05:15:07 +0100
> From: kernel test robot <lkp@intel.com>
> To: oe-kbuild@lists.linux.dev
> Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
> Subject: Re: [PATCH v3 4/5] cgroup/rstat: Use per-CPU locks to build flush lists
> 
> BCC: lkp@intel.com
> CC: oe-kbuild-all@lists.linux.dev
> In-Reply-To: <20261223165031.435143-5-zhouchuyi@bytedance.com>
> References: <20261223165031.435143-5-zhouchuyi@bytedance.com>
> TO: Chuyi Zhou <zhouchuyi@bytedance.com>
> TO: tj@kernel.org
> TO: hannes@cmpxchg.org
> TO: mkoutny@suse.com
> CC: shakeel.butt@linux.dev
> CC: jp.kobryn@linux.dev
> CC: yosry@kernel.org
> CC: ast@kernel.org
> CC: cgroups@vger.kernel.org
> CC: bpf@vger.kernel.org
> CC: Chuyi Zhou <zhouchuyi@bytedance.com>
> 
> Hi Chuyi,
> 
> kernel test robot noticed the following build warnings:

Hi Julia,

Thanks for the suggestion. I'll add the __must_hold() annotations
in v4.

One wrinkle is that the head of the flush list can be a descendant
of the target css. Clang can't tell that head->ss and css->ss are
the same, so using head->ss in the annotations results in false
positives.

I'll pass css->ss explicitly. Clang 23.1.8 is happy with that
and still warns if either lock is missing.

Thanks
