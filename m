Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873321;
	b=IC2QO/fpSqV7r2z7mtuyJqtsHap/S4E6AkagsHIskwFBl07MYYScO0ZwM0dHjrhRZ0wq
	 uMrudxj9LvLF80YtsjaSFCoLUwC/RJnvmdzX4XqIISuwWMp/balP0JggpWrnHE9xNjz+r
	 26rTWpdXkcKCLGBNu8VfHP1mGsIwlO1tOLYnhGTozI3nyJAkXVu2hs3qg/zNc0eFMBeLL
	 2/OwIiniOb2Kh5i2mcmw9baLn92SW+aO3ZO261mHdAQPfX7ygKKz5XHi7U4oHmv6ZamwU
	 eWsUk1EA7X6PKo26cGTQ0dzXn2musE864/EHZbONNtRrTBx73T57Sb3Pyj4nX4m6mew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873321;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XFZAHdt+SClmeP6ECxEskHjCqAzujEKsmA6L4C5pudU=;
	b=P+V0QDZylCwjWVYSdaACpLbFH3xNk+7wEV65jDj9MAtmjLdX0malBcoYBXkH6dEH/fvl
	 I1XKhZRHmUeoIVorLHF/KpP0aZASA6hz8AIU0pt9LRhyTyX+IeV2al3N/rOskQ9yX1P0W
	 Nq+9ECTuGP/kwPn4TYcXWHCHeXBVexEuzrze6ga01CXlSl9UuwEVXIG8Faw94lECH0Aoj
	 DcyE5jVtXdqV+nkcxgqp3FVahBz3ZmF1SJkKgdCQFlneYxFF2pmxqjeSxUKBIB3gxcQKK
	 6N87bZfdMy2L2Am5KTk8/3Ll3ju182mbLodKs4OfD/gXZxCmcR3FrPLbQ/WHh0fswcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaS9m6oV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD0B606CB94;
	Mon, 21 Dec 2026 17:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaS9m6oV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CB6A1F000D9;
	Mon, 21 Dec 2026 17:15:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873320;
	bh=XFZAHdt+SClmeP6ECxEskHjCqAzujEKsmA6L4C5pudU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BaS9m6oVuxwb8+mDDlM21RzpE4TD23J8FlmgeHk005JkANqsIugZkfr4mjdobO6hm
	 I3GfTkyPi/xin22638Z6coLqSsaRnpl5jhv9U1+e4wL77h1yQ/LkpvipSV/PQE4f2y
	 iZtAKrbGsJeeK3zCrBAqo1q98JI0z9h3YjHxYeUJItCY5VxZ8LwoA8Cj91oqN6rm+I
	 tKH5CA6ZD+Nh6sFqmtWOFDnEC+T8Zmz9Sc3eR/0JMJu9AI4vMvnDeDY+K6eZktrIv2
	 wTzAjpM1K0aPwfl0A450k9bXvdIJIH8VtBE0ulg6aGGUhvyID6hkABLIwpmC0UU1cD
	 FfxKfi2iJTyGg==
Date: Mon, 21 Dec 2026 07:15:19 -1000
Message-ID: <33432b5ed003b6a1e149ca715910c9f5@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>, Jonathan Corbet <corbet@lwn.net>, Waiman Long <longman@redhat.com>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Zefan Li <lizefan@huawei.com>, cgroups@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, Ridong Chen <chenridong@xiaomi.com>
Subject: Re: [PATCH cgroup/for-7.4-fixes] cgroup/cpuset: Handle the mm of a thread group whose leader has exited
In-Reply-To: <37df1b6d-3c41-4623-8c40-a7ad66ba302f@linux.dev>
References: <20261212130049.185644-1-ridong.chen@linux.dev> <560b68c4f0a15a93bbaf7f2db4e91429@kernel.org> <37df1b6d-3c41-4623-8c40-a7ad66ba302f@linux.dev>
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

Hello, Ridong.

On Fri, Dec 18, 2026 at 05:57:27PM +0800, Ridong Chen wrote:
> So css_proc_iter can cover the nodemask path, but not the attach path.
> As the fix is meant for stable, would it be fine to keep it as is and
> convert cpuset_update_tasks_nodemask() to css_proc_iter after your
> series lands?

Yeah, that works.

Thanks.

--
tejun
