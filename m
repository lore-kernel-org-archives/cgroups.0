Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361682;
	b=B4LG1Oc5MNCNz4TqgIJrd1rhvCCnmuFzwcStyGcXR341latIvkVsZk2UW6E6N2x4sQaC
	 nEzv9cFpPREe5qWFwMmgNgdGDQvoNbjFBk+p77nTATIwTnm/e0yZDjgzQEfiMGsOmzrD/
	 M00fi8IWp0jcrqA/Csu++3Cm6X/CQSSy2ld/FKxYU3GNkJHrEEHw3JjMBNCN9iSGJwKUz
	 SRrzds+VlTJPQpyNzSfmFiMPcL3bRtEI5IOjsys9KQuAtBj9riEI6XoFrGh8atJRXudpn
	 uirX1OUqanHjL3QbZTYY0kchhGFlngulo1Uyv40nINKKGxUla4CP0AZRpyuNCnB8rvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361682;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=psC4NgKCtEYat/Uib4+IFSS0sQa8liAyXOKNZfMYvcA=;
	b=S0tJTqv0nqyU0Yt14EvnXZ+I5odgtcvqET6J4xQ+EHL3JisGwGXG5BGNMQbp9/Mt1aPW
	 WH4R0T6Vr/9oO8fcmKvsVAGDt5dqZViL+nO7yqY7/ek8AyZB/WYzo5ixnJlPTneG2CGjp
	 mvzhEPpUWXhWVqT2cSWefX8am6Z+lg6q3XMTcoScmtcFYPd5lLEEB3rsk98+G8rM+v1Xx
	 JDYda6Zy+kdoxrY/tyPZ5tgpgw3uLlvSfRAGpQGcQZGafW9Tdk9WKGdBn7qCQuKrYrLrV
	 hkiLwZvGg830soZllybSs2jJpR3MOroU0rvhNVDecp0lzgLgEbmr9yhMKbMDFwdwivA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6s24cj3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E7A606A332;
	Tue, 15 Dec 2026 19:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6s24cj3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19BB81F00936;
	Tue, 15 Dec 2026 19:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361682;
	bh=psC4NgKCtEYat/Uib4+IFSS0sQa8liAyXOKNZfMYvcA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=O6s24cj30yNNIfwBd1dmXbFt2suWYwA/p/HHud/1VEiCZUu8Fz5wptBgnamJMCvdq
	 2S3m4IMaukAVlrNyqUus4p2QwLQFylH8PD/Yt1HkcM8mPQmH9z3yEDruwi+sGk9TOd
	 +VRhEbsbgJxF0ZddLZFj890Hqil1Q/10Ej552Epb6YZx4wuQYkYu8kommsFrhomfyi
	 C+vWdLfRVSSAYbwqjFMTJHvrAMLHNgLrblan8F8Oib01GCSGYZSGDX5CGiRDEOxrYt
	 ne5a7opPi1R3GpHU5oW//Aa9aKBCpERKM+83NfENyDWulJc9JLlJd3TGt1LqaaxF2y
	 PDc/1DMHaO8xA==
Date: Tue, 15 Dec 2026 09:08:01 -1000
Message-ID: <6b340589b0e4b76926a00da3313e6f0d@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: mahuixin <enjoyyourlife615@gmail.com>
Cc: hannes@cmpxchg.org,
	mkoutny@suse.com,
	shuah@kernel.org,
	roman.gushchin@linux.dev,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3] selftests/cgroup: wait for fresh freezer migration events
In-Reply-To: <20261210193907.15902-1-enjoyyourlife615@gmail.com>
References: <20261210185848.12611-1-enjoyyourlife615@gmail.com> <20261210193907.15902-1-enjoyyourlife615@gmail.com>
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
Content-Transfer-Encoding: 7bit

Applied to cgroup/for-7.5 with the Fixes tag dropped.

Thanks.

--
tejun
