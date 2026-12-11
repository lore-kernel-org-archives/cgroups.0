Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955854;
	b=b/PA0MbmFYrd7Jzs0HUQtTwGE1bDVkdC0PZmw7u4Xrn8KbJ7Z6m45uMFYRS8WlLUBOxP
	 EQWvjb3k4bfBw0R6DqrzJE+GeV5Zn1/ibboj8K0ztVamkm4yxUqA8q1tiv+7iopMKodag
	 Z6zONJhbp37+irWgKW6VpamGochzWi21LAOSZXRK1cGU6gjaHaIpg+1pntIXrV9CNhR5M
	 pLpR6pHgzDQtBXDl41vHK5OM2KqCNYLxtqzkFvdvJ25MbnAz1FHE9mF+/+6eZj5kOXcIe
	 oaOG/J7JD83Vc1+1q5iUPB7BXDMHtW7AFmAOYYTqQ4oq6ks9ywXN9buiFHWgauAYyEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955854;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=ajDPi9TeydM9d+m22Pvarr8lXvUoJezQDDhwzWxBPU0=;
	b=c5GcZ8mNNfDOGSKFhspmyQHWcKuiQnNabubHjYBHV84OLWveVcQBs6eLFM5s2qkZ8/Q5
	 lcnVHipkGsAA2TBLQAtguhUeRLYb72e5jaFPaKpUc9RSKgLwZfCtz3lNAPJ3ONe+vp/ND
	 RjDtWEssaC85mHDxVN+xMU9yLCOebRBg0lVzLjitBaEkRS/2vcu7WlpWfhpfkTdRe2PE1
	 sWydNn6jTc0YyT07gUV572i4RRvTa+pVdAPkIQbHKam19GThyCQbilG06Is7F+lECHVCC
	 b9E6uXJld/Xv/9wpRf9pfLgHz7L1p3Zx1mBZ2SWnY97C18VgL+bM9wkZpCJPUcS44PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tj0X8xLK;
	arc=none smtp.remote-ip=95.215.58.41
Received: from mta1.migadu.com (out-41.mta1.migadu.com [95.215.58.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D01AB606A31D
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 02:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D01AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tj0X8xLK
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=qRUm4RBuWeACJBe4JRhwzXr6FPE9jBamyjvv3rtURKk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796955851; v=1; x=1797560651;
 b=tj0X8xLK3kJyuL18zOooD5uhkrTv2LhY9TfwcWs1tJl1gN83B/rwiLRG+t+m01SiGgCFKyOD
 aLoi3oht0OyA7ZYzJOufnERigNWiDr6cCAqfI8VGaekTyGolDKPYZAStFWXsEVvwdESboi5cuZO
 /l/Iw5lkNmQa4pVZAck02gI0=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2a4f5f9aa6d96b17;
	Fri, 11 Dec 2026 02:24:11 +0000
X-Mizu-Trace-ID: 2a4f5f9aa6d96b17
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 0/4] selftests: cgroup: fix error handling in
 test_memcontrol
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210173816.eb13aca920d4051e2ef3cb43@linux-foundation.org>
Date: Fri, 11 Dec 2026 10:23:52 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Hongfu Li <hongfu.li@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Tejun Heo <tj@kernel.org>,
 =?utf-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Shuah Khan <shuah@kernel.org>,
 Mike Rapoport <rppt@linux.vnet.ibm.com>,
 Haifeng Xu <haifeng.xu@shopee.com>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Hongfu Li <lihongfu@kylinos.cn>
Content-Transfer-Encoding: 7bit
Message-Id: <20E268E2-B75D-4ED4-B27F-24311325F440@linux.dev>
References: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
 <20261210173816.eb13aca920d4051e2ef3cb43@linux-foundation.org>
To: Andrew Morton <akpm@linux-foundation.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 11, 2026, at 09:38, Andrew Morton <akpm@linux-foundation.org> wrote:
> 
> On Fri, 11 Dec 2026 09:23:58 +0800 Hongfu Li <hongfu.li@linux.dev> wrote:
> 
>> This series fixes error-handling bugs in test_memcontrol.c. When a
>> read or a syscall fails, the error is lost and the test reports a
>> pass, hangs instead of failing, or fails for the wrong reason.
> 
> I see no problem here ;)
> 
> Thanks, nice easy little fixups.  Added.
> 
>> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> 
> Does this guy ever sleep?

No, He's a daemon :)
