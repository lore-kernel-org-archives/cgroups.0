Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524452;
	b=T3RILI+dDzVkqrbB2qFcc3rH1eBAI9galAP1gYZBZvej4D78XyHWYEEpOwRsjztD1AdM
	 pS0P+7NkNIlW+P0ScGjHl/RZv1dAJYmExK+6crbhw3xOYmMMyKt3A8+eorcf3ki/3r/rq
	 6gLYpWYA0SevJPIjsUmPDF2kKWNtRVtW0OtqLxhPrDr2D89S/Hai3k0dadwiS3B1BJJLx
	 K5hCXsNKGKrhtlJqghhvRoMdCGldnJPNuldrRwnw7+m7eK0RdbrIM05P5/q19gEhAtcOY
	 jwIAcOD8DR3F/YWz0EYvc4I26nCmxiqvZ5tivEzTPksj7RpTBfYnDN1avlBywGzv4Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524452;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=bUmsyDiOZDyz1Qi527c02Th6ueSHVsKTXML5RpRrEUY=;
	b=TJkmzAllfQ1p4GvTqI898GgLjJN1TZOAhlo3eVqtBT0FKs48/Ux4PwKhUVUudYwz6kPU
	 J4g6DasIgXwFOQxFXMCKf4gp/TXAGvBOsGexVfO76//HHGHqiwnU+kfz1EAz3xnWoF9Xj
	 WnOqXVE4hKM0U8pOujYCrrBk5ekaK6QtCDA/7mSt+ZRqbEyoin0V+WUXNSpHyBi0IRw00
	 XgQCYRG6zSHUJ9qje+bBQFeJp54TG9ULgWmBjTHqjJbGKSiJWOzlVIAMtLS7bZs6LJ5b/
	 wvVub+YmylVAgz8ThHNszkNWcTat0wd9DF3V2oLtrOAgx6RuoKbpEZGLuF8bLNpHvuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXJPI062;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB85A606A329
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 16:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXJPI062
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 341CD1F000D9;
	Thu, 17 Dec 2026 16:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524452;
	bh=bUmsyDiOZDyz1Qi527c02Th6ueSHVsKTXML5RpRrEUY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=ZXJPI062gBVMZS2DKMCYDB0gkOnMru1TeVVjzWupKVfpA+xid+odJB1krJTIg1GiR
	 qI4mtSQ3nb5t3BO2iIO1AO47EQw5M9B+aZA2kUNzjP+jZzwhpUopifCiz54JQuaglC
	 mJdnqTjBteiNijB02J5AePjdKg2tdYE8ZMSQsewAGPcETFbnffDqLjq36KTpN5wOQh
	 O/pWuodkMEco1s/Rf6AJL380Yvi0MQauZdxTovVx/E/Xld833VnNi19WSOs+4OWmYl
	 CRfceD1mGU9R9JFaUl3G+/td9PThzelzCNEC+osUfRvkm9J9fE7X9wBmCudJYBsXE8
	 RR5S6DPSOB+Jg==
From: Roman Gushchin <roman@kernel.org>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>,  Michal Hocko <mhocko@kernel.org>,
  Roman Gushchin <roman.gushchin@linux.dev>,  Shakeel Butt
 <shakeel.butt@linux.dev>,  Muchun Song <muchun.song@linux.dev>,  Andrew
 Morton <akpm@linux-foundation.org>,  cgroups@vger.kernel.org,
  linux-mm@kvack.org,  Hui Zhu <zhuhui@kylinos.cn>,  Yosry Ahmed
 <yosry@kernel.org>
Subject: Re: [PATCH] mm: memcg: remove the redundant rcu_locked flag
In-Reply-To: <20261217071515.382495-1-hui.zhu@linux.dev> (Hui Zhu's message of
	"Thu, 17 Dec 2026 15:15:15 +0800")
References: <20261217071515.382495-1-hui.zhu@linux.dev>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Thu, 17 Dec 2026 16:20:51 +0000
Message-ID: <7ia4wlp7vpy4.fsf@castle.c.googlers.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Hui Zhu <hui.zhu@linux.dev> writes:

> From: Hui Zhu <zhuhui@kylinos.cn>
>
> get_non_dying_memcg_start() now takes rcu_read_lock() unconditionally, so
> rcu_locked is always true and get_non_dying_memcg_end() ignores it.  Drop
> the flag from both helpers and their callers.
>
> No functional change.
>
> Reported-by: Yosry Ahmed <yosry@kernel.org>
> Link: https://lore.kernel.org/all/CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=aefO9_sLqA@mail.gmail.com/
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Reviewed-by: Roman Gushchin <roman@kernel.org>
