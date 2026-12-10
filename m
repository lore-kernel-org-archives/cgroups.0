Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870912;
	b=OHh/bokh0KxD81mLbWsbBUjqz4DhQeEnuG8wXfuMCxG/aiQzUcUhmXlK6l4C64xJFsRO
	 fV13elFR7Ck5s40BF5YNzw2b9OVXLpzHa6aHxk+7btsnrupKLdQwgtY0Elj3nZqqCRO+D
	 S2Sk1whMqufFuI9yeoaiU5ocH0MhOCs/toXVEaMLO9pwxs4Ai1yLRcYSOyOQjvk2YIZDV
	 8kuVfC3DuZUh8F+vbqgAauxkUEpu7mat/GAtFW4bgPfkBO4UHD0rK5PPW5ggVAG4fwZuN
	 nQIgj5DN4k5ykoRUdzUjgMmzgs8opUKqo4rfy53FKLncn1y+lgiSuOZ1SyhEIU1B3ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870912;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=I6QH/S8eFaexfTg+qcICQxAS6LdiqLYH/VUhm9DDe+E=;
	b=WcIuQGyq1JUb5DeecUCd55GbkxOeN90o8IJX7COKULVP/nXiFRDnpXeolkGdXtuuT81e
	 ixhrBFDPnIiiEGPBoB5aTenKaMKbChKXEbS+EYdMQpjE3gyaN7Yy3YgDMm2oSVNxP5HuR
	 rIA0nzvT/DCljoPFFgfQ9UJITcAoNKnNCqOUWbgKPSq4GRY7R12J9+kNPc8/gf9qsV9sc
	 w9s4k0eIioQTTQEThn+O+3E7DClXGBxrMxoIbrBHkKdFdfo32kYIeurFaR8lUVbFAGo4f
	 LKH3mlSVNG/ZHct9W+JxnxqPBa5XBHWknYnSndJ7JRrdDysolwzJMqVZ59TmKi/UcsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HzFhOb0I;
	arc=none smtp.remote-ip=95.215.58.113
Received: from mta1.migadu.com (out-113.mta1.migadu.com [95.215.58.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E095D606A325
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 02:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E095D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HzFhOb0I
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=bkvU+TU1K/xZVhgMUlftAAhzLGp3Pm4DYt84Z31MDb8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796870909; v=1; x=1797475709;
 b=HzFhOb0In+CeL/M094zopCyF2uRMnsZwureLSha5wGAGvCsOUraDdxhkJmrY2EXlWaF/QCIg
 AF3CZsv0m64mSRg5Za/INI/9UJPkUDQgDNaZ06xJdxToIQhGiP/27ylForVpmI8soOovIWCKb+m
 c/vz35+gBqZ8Uey1WAJVgErQ=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b4d8afd518159116;
	Thu, 10 Dec 2026 02:48:29 +0000
X-Mizu-Trace-ID: b4d8afd518159116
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
Subject: Re: [PATCH] selftests: cgroup: fix pipe fd leak in test_memcg_sock()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210010125.723547-1-studyjinhuang@gmail.com>
Date: Thu, 10 Dec 2026 10:48:13 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 =?utf-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Shuah Khan <shuah@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <0F82A4FE-73FD-4F44-992F-21AB7AAB35C9@linux.dev>
References: <20261210010125.723547-1-studyjinhuang@gmail.com>
To: Jin Huang <studyjinhuang@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 10, 2026, at 09:01, Jin Huang <studyjinhuang@gmail.com> wrote:
>=20
> test_memcg_sock() creates a pipe for each tcp_server child it starts,
> through which the child reports whether it could set up its listening
> socket. Two error paths jump to cleanup without closing that pipe:
>=20
> - if cg_run_nowait() fails, both ends of the pipe are leaked;
> - if the report cannot be read, e.g. because the child exited or was
>  killed before writing it, the read end is leaked.
>=20
> The leaked fds stay open until test_memcontrol exits.
>=20
> Close the remaining pipe ends on both error paths.
>=20
> Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for =
socket accounting")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: =
https://sashiko.dev/#/bug/linux-fe34da2e-65ed-4efa-8c39-30afefad3e4b
> Cc: stable@vger.kernel.org
> Signed-off-by: Jin Huang <studyjinhuang@gmail.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

