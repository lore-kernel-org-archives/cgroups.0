Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955465;
	b=NJAbYArhKV4qV25xzX5VP2aNBFuoxMRH41v8mi5QezYOAnX5mEtRkZjYgI0+iwWV/QCa
	 D6quyTxSLLKE1v1VHAKzMTcF7cqMOTIgx2pVzaKec13ZS5sBYGVf9DnvgUVUJyzVjMQsK
	 s5IJ40O9MAJ2p9QUhg+dlE01ZINSuXnI92KRI8rna1ySuTW3vVpy48NSXpOAXs5CgzigT
	 WUo6S3ANTffx0ECVg+bsWUMpWDS3vCOS72et76yJCjv10xG4cdaoryc7ENGt739+czfbw
	 UdS8Tj9sptDawKQaYw58FhsTxYBILwLl8jhpwb6pmHOYqt5qR9uzF15OoOFdOHsW7zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955465;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zZILh29yRbRFJdhrOlFhJF/gUhO21k/C41VXxL4TPjk=;
	b=f79GK139PIlbN5NDg4inS8ggi48yfZgEbTpmU/WtqG2ilP+A8YxaviD6aYfDFBBpcjH1
	 AyHwmCQfhFOapPVVVglZYq5VkCHd+hCKgiuaMkUm+QtZJkurYFBv1zy/qsruJPM5gWNij
	 hySo8Jpgapz79q/w/8buNui2odwyfyGjd0+gNtGLz1TpZ7o0kDUFzxAFiACSHmc5bSZCf
	 uml78OO6vu8ovlg9EmAIopPfAsNjA9AJbY5V5NVMNxsEKGDalYnKABpAhMlgWTlcmpv8C
	 VelWyLNzqAnr+zioVl3j9zrmu0iQXsXZQ2uayAqclwJKXuEow5At4tP4ofNgefyz3lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ls3FVvzo;
	arc=none smtp.remote-ip=91.218.175.7
Received: from mta0.migadu.com (out-7.mta0.migadu.com [91.218.175.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6B4606A31D
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 02:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D6B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ls3FVvzo
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lpDXI1o4kvz1Xo/h9wJ4Ze2gpLeIrZ0lURHS8s8dtlE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796955461; v=1; x=1797560261;
 b=ls3FVvzoqwhl8fC0LT9YwjqnO2jS2hLoznmoO3dQ68LVwUMjwx6zySQVcPtU4fP4XlpP6hwl
 2Rz2vMe/Gz1Z/I0hj5bHBeR4bZWqBvE7OaCBf2sqnPCSfIGePsBLL7haf3uVWkzx9H+RMjNUiCm
 LNJw2+9oqSmRGroVyDvGczhs=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b98e561349fab594;
	Fri, 11 Dec 2026 02:17:40 +0000
X-Mizu-Trace-ID: b98e561349fab594
X-Migadu-Flow: FLOW_OUT
Message-ID: <affd290b-d7f3-4466-ac9b-f822269e701d@linux.dev>
Date: Fri, 11 Dec 2026 10:17:34 +0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: hongfu.li@linux.dev, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Tejun Heo <tj@kernel.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>, Shuah Khan <shuah@kernel.org>,
 Mike Rapoport <rppt@linux.vnet.ibm.com>, Haifeng Xu <haifeng.xu@shopee.com>,
 cgroups@vger.kernel.org, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org,
 Hongfu Li <lihongfu@kylinos.cn>
Subject: Re: [PATCH v2 0/4] selftests: cgroup: fix error handling in
 test_memcontrol
To: Andrew Morton <akpm@linux-foundation.org>
References: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
 <20261210173816.eb13aca920d4051e2ef3cb43@linux-foundation.org>
From: Hongfu Li <hongfu.li@linux.dev>
In-Reply-To: <20261210173816.eb13aca920d4051e2ef3cb43@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 12/11/26 09:38, Andrew Morton 写道:
> On Fri, 11 Dec 2026 09:23:58 +0800 Hongfu Li <hongfu.li@linux.dev> wrote:
>
>> This series fixes error-handling bugs in test_memcontrol.c. When a
>> read or a syscall fails, the error is lost and the test reports a
>> pass, hangs instead of failing, or fails for the wrong reason.
> I see no problem here ;)
>
> Thanks, nice easy little fixups.  Added.
>
>> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Does this guy ever sleep?

So many patches reviewed by him lately :-)

-- 
Best regards,
Hongfu

