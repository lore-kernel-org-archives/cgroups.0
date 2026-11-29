Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795971534;
	b=H2YoxXeiZMk5nicagGPjgOUq3CuSiRJco5twbFLG2DqsDh/rkq0w4xVdfAM1vXzqB7Ue
	 0ySN73opgVTlMwU4oGcmvyhvbQpXbPTt/5mE8S0g967PUp4vbW4Sla3RPs1KIrGw4K3py
	 1fUqB1IvuDBoJs7etdhq/blDSBL8hevIxkSK3RQzY6mzJO1GBsv8Vgilbohulz0co/41Q
	 X2sMCysJhFydUj4kfmXbuUaLr98IdPHMNIqmpmnvMTeiPaY9cICFaNLPUcwFP6Tk3aDpa
	 PWD96o7RC3wEawoi8+Qf0mzfDdd6Ycodvm7jWT/Vr8z5+JcpBaQ0E0nzuakEe9U0OeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795971534;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4LbCSOuFUxaAbgbry8NJyMhs0LAzkQdThhLhEFw7g0Y=;
	b=2BfRKZD84p+TPfoI2dcdy2Jbpa1sbeR9wMjjQmtOfr4Gwr/ha7PFZcBELFHw/ZnG9l8o
	 k/Z3QcSMlt2n+H0Q4fUqmKONW6VVgDo6W3h+CUHalnaWquqh9ynWPa54zfdxqVjxF+k+f
	 1PQ6qnaYblsuAxlg4m9vp8pfXXVhGWER2jyQmYMuHIEOKHTdi41NoKZdHTY7tvRjaljXD
	 CIE+JSoORRa90m6YYCGdJFLez5qrImABwpLkLAW3Y+Z2/XUcJ3ZeDhENVJ6WoJGuThKGS
	 ilz2l5HngARx4UyD9kQY9Ua4UqgPeKf/1NPpUYhjC6opyCWh6KK6kHjDFI/MhT9s/ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Prisokmh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9B1606A31C;
	Sun, 29 Nov 2026 16:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Prisokmh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 360471F000C1;
	Sun, 29 Nov 2026 16:58:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795971534;
	bh=4LbCSOuFUxaAbgbry8NJyMhs0LAzkQdThhLhEFw7g0Y=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PrisokmhHLG9QRsAwKJ/8MQnoMbmFA/S9SX1b1+YdiOl4Bz9YNWNMm/DtukwG/jAA
	 kSqTMSiiEaE3zHWglfIYD5tP024Q3KdV/AYQ/Io96zJvNCBlJKcjw3bKub90RNAFV5
	 6tsqapVYe/raW4PB2/Pvl0fwHNpr/4ZZDw76JlOo15NeS8yPlIKGDBZjBO7FEAmDqs
	 FO+hihsH5DGK8MJ2HmJMqIckJU0JXyzKcVyoZRlkJLbU6+R2y5x2bV9isOng6+XaA0
	 TIxzYYG3pSKqzKrOfiTkKsEM9zVsPcoDXFr9P8byjNsURkkKjoh9UkfxaREFZk0+4u
	 MX+aAUrKZR6yA==
Date: Sun, 29 Nov 2026 06:58:53 -1000
Message-ID: <b25a6257953b776dddb7b02ba6083a38@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Shuah Khan <shuah@kernel.org>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v2] cgroup: Preserve sign for fractional input
In-Reply-To: <20261129150117.67061-1-zhiqizhangg@gmail.com>
References: <20261126065958.89207-1-zhiqizhangg@gmail.com> <20261129150117.67061-1-zhiqizhangg@gmail.com>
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

On Sun, Nov 29, 2026 at 11:01:17PM +0800, Zhiqi Zhang wrote:
> +	/* The whole part does not retain the sign of "-0". */
> +	if (*skip_spaces(input) == '-')
> +		frac = -frac;
> +
>  	*v = whole * power_of_ten(dec_shift) + frac;

Maybe read the sign once at the top and let the whole and fraction parsing
deal only with unsigned numbers, e.g. by switching the whole part to %llu,
and negate the composed result at the end?

While at it, can you also add an overflow check? A large whole part wraps
and gets accepted, e.g. "-18446744073709551615" written to cpu.uclamp.min
reads back as 1.00.

Thanks.

--
tejun
