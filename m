Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110305;
	b=LDL7OdlWcJQS0Jk4AXZvA34L8lWmUSBVH0ZyhSi5sbSWEyPNvdTrAfXpovIHRRp6o2wH
	 nvv3k8RUMT9PFbhZBVR8gNqvnfaXI9PKUpuxedsUfZ2Bo8mpcVo57NQaA1mJV246t88QF
	 JQczy3ZHy2wtWept/lncWsEUsHYceYrLXoIvHLDBmkcQkOU0h9iy2xKPHx6P3pJk3KRlG
	 9uqRUNAsVTpX5rIuvB2ClDgPU1yYu0eB8bEdobDo5xKn4Ize+PC4WhCg0+XUYLoeSrFbe
	 6kO/+MlVJoDUZNR/YnWFxZoRYFEsm7owbDRIy4B1I44fI+m9lwnz/AgrCp98/urRqrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110305;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tDUUQhTOzTPtydhr7T8nuVH7BBEp3FIIAVcbGEuT58g=;
	b=ixPg0Vgl04ltReRHyYMreaV71pKvwYYw2iD1gyylS3id3oV+bZIQbFktF3jIUXcz5DfA
	 mGbvkD8yFQXfKKfQriPqzZXjE3gvvqut5WwYWUvEYtorWtFext254ZBA6tIZH4fipIxUb
	 RgjmrnbONpSzdce2CAGMg8IOoQW4N0fG8hXzAWsM7qN4jcMouxS0AK1mbIxSag7rSHA4p
	 xGbOJlLSR0GKivr3uvga2FkIHD8x+hgFuY3BNR/rMxyGYGYQdeJ4CTbtAx6rj8ruL2r9z
	 ELgyn7wIXtUuiAKKhDxaqhA7Mc0zLGt88CBQsFq8jqojp1mKO4jenWCnBDSXDh6KnYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlcfWmgM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25110606A337;
	Tue,  1 Dec 2026 07:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlcfWmgM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 922D21F000C1;
	Tue,  1 Dec 2026 07:31:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796110304;
	bh=tDUUQhTOzTPtydhr7T8nuVH7BBEp3FIIAVcbGEuT58g=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BlcfWmgMjEBbFSrRlSf6vWVzzdRBEEgdfy5OVOZ5pox9shIQkLAh6XmAM76Ex/g0+
	 VQbpsvSxrAz7gkVXRSrTluszxTufIR5g3+To/NU/rDScs2YoSgeQcY0LzDqABGC5Kr
	 MIVLdq6aXh9t4K4Y1wtbqnVCDcS0zKGo3dGxL7wNl9xQHbyE/Shf6tNLWM4BF6cwwo
	 FA1OD1t8gh8LD9KV6DXgHXQGqhnuqfmA8YfHX8Y3tjUhpBIpCJHq2s3BPCWkGfBh3w
	 0NktpF9CtfPESqpTx0mUW8gpYX5YjgfegihfEhl9RMWB3myGnKhnphhvtTADPVIfT8
	 o1q7UOHlF/YsQ==
Date: Mon, 30 Nov 2026 21:31:42 -1000
Message-ID: <99f0b59fc42085f9485f5dbaaadece9e@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Shuah Khan <shuah@kernel.org>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3] cgroup: Preserve sign for fractional input
In-Reply-To: <20261201022211.7609-1-zhiqizhangg@gmail.com>
References: <20261126065958.89207-1-zhiqizhangg@gmail.com> <20261201022211.7609-1-zhiqizhangg@gmail.com>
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

Hello, Zhiqi.

On Tue, Dec 01, 2026 at 10:22:11AM +0800, Zhiqi Zhang wrote:
> +	whole = 0;
> +	p = input;
> +	if (!isdigit(*p))
>  		return -EINVAL;
>
> -	p = input + wlen;
> +	while (isdigit(*p)) {
> +		int digit = *p++ - '0';
> +
> +		if (check_mul_overflow(whole, 10, &whole) ||
> +		    check_add_overflow(whole, digit, &whole))
> +			return -ERANGE;
> +	}

Can you keep sscanf() for the whole part and just switch it to %llu after
reading the sign? That would accept whitespace between the sign and the
digits but that's fine.

> +	max_abs = negative ? (u64)S64_MAX + 1 : S64_MAX;
> +	if (abs_v > max_abs)
> +		return -ERANGE;
> +
> +	if (negative)
> +		*v = abs_v == max_abs ? S64_MIN : -(s64)abs_v;
> +	else
> +		*v = abs_v;

Maybe just range check against S64_MAX and negate if negative? No need to
handle S64_MIN.

Thanks.

--
tejun
