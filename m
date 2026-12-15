Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361681;
	b=Nt/gghvOaYTgGHpsXeZOfTKN/268UbJyB7bIh9xJbNzs/yTdoxIa+kuhULMNRXRA+ni/
	 HxOjwTpp/iYV6JS79fbEs+DlZcJs7Rnj3AxeLxovbnWGJbIT0vqGTLfRKvDErJLT0ehvp
	 hxjnqgCAcJIbR33S2yKukz6BKZ4Uq4YroVmHn9W059XHBIcKKAzcX9iGcfevIcOA/w4US
	 Qqg+fgsMAaXlSgTO7hk+zJpPEpXHJJYp55OLoUQ0L6HhiSH5qKqIFSsB2aOaRwVXKUbI8
	 JFAOVJAa64aLD6OZeKh8h/67l7RzRfLwP95jqfCHlAQkCP8PHk1o0Gix5txeZSPLUSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361681;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=psC4NgKCtEYat/Uib4+IFSS0sQa8liAyXOKNZfMYvcA=;
	b=AiKu+rf2KOgIK9kOQGusVMxhcGUKOB+5KXViO+QDWcJQsjUfLTu19jxrC4FAZIZxmGOZ
	 p42YoA/YYod2age2SMj5uuY0oCBmwzekeaEqwBcgEOjM2nQ4PySPev5h1ucplLMHeWL61
	 p9qktHl4WduuxbgZYGvOg3n8L53HTHPJd99tZwoOpVpRm9ciH+VT4H4Qvv/OBE2h8URWx
	 9+CUXFIf4lyzxC4vIxLp8xuz2JnOOKE3FI1LA6g0KEjfxSDg9i4fhTwBQfifhvjZW9paQ
	 WitCCoI0Hj0OSQxsmb4kRL5+odDdNjBxpxS74Vvf/TrRNE16D1BSGI1E0yyQ26A1jCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7CyhYFj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931B9606A31D;
	Tue, 15 Dec 2026 19:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7CyhYFj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F31791F00936;
	Tue, 15 Dec 2026 19:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361681;
	bh=psC4NgKCtEYat/Uib4+IFSS0sQa8liAyXOKNZfMYvcA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Q7CyhYFjqu5l4Wy0rBaDULlQVlfMh6jOZ5I79zFasgOD8joeqKzqXW5eAoiO07EOv
	 gXoC1ga8t/GsylORyAylwcopwcYQyuY2Hr3yuqwbUvq+15VyQu+FmhKLSJu+XNz7Ip
	 02pNBjfEIXvpd7Y8BzICzNElaiWEwOHLTWYd3MnKVjT+uBOPpELPx0EI4HZGJN+0Pm
	 YHE4PRhhk2FMZx0o/Tx4LwrncBohxMcXj9WfIGLzCy2qilNRxs30Mvm7+rO60TDyXr
	 jqOq3JlRg4laMRFpIsudSwJbaqsgV80qU8TrmKXt6nAcHodrgUK0qA0GIcF3tAkXaV
	 JYOPm9Kb5fB2g==
Date: Tue, 15 Dec 2026 09:08:00 -1000
Message-ID: <43409e3cedd7a55861ef292a6cdef08e@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: mahuixin <enjoyyourlife615@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/cgroup: Rebuild cgroup_util.o when its header changes
In-Reply-To: <20261213062859.11815-1-enjoyyourlife615@gmail.com>
References: <20261213062859.11815-1-enjoyyourlife615@gmail.com>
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
