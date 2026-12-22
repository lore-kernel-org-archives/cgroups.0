Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.129
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972643;
	b=vDDF+UGmBLSFxgXcfYUWOrmYIkjVYmLti8BPnnPz6lSCyEw4DtKefBPsQvPINl5Ogsjb
	 0y5Z1Qp3fqQdIfRDekFns8LYiVhAdLKUiDkG5UWFqUeE7+HDVW19YWlw6JT36/vyr8oX/
	 QBSVhtm/vFRK1yxATXL4oTfk6BCXPX5hssQwpspg7tg5xNo1o34vwlZfChwRMl0OBEOt/
	 CCbSHRHftCNep+n5zfITndC6SQGIiuSATlog5qbAGCveKv4G9bxQGDjDU51mgQAXQ12pu
	 VA/UMI4eVeBkaIxTLhN7p6/hSLJoDcoeCGQsFaePriDHXYunSv6L2D0S+Z5NV5GY0NA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972643;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:X-Mailer:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=SuJAZ9LACqd5PmvL+qw0YbXJwX2EvqeL8xXjRm4s+ZY=;
	b=F3/y3t/EVDXtI6S5ckIoGoBaJ6L9Y0Zral4MKDWoRhlPuds8zqfBnZAC5TXA7wgptYhD
	 Uf1+eSEQraou24gBO3n/HdNYsx+OhWwwtlef9hOLKgyhUqIPwHA8iaWzBjzaYKtTSl94M
	 zq55WWwbg53zOVYmTZQ2VFJTd0K7qwLQ4d5jH43VCjTksv3Rgx/T9Hs5lr1aVxVFCMNyJ
	 t5mdjr9rFW/4XsOGekiqpFzAUtV4kJkHycw+Ys0srg63u1SMX5h1WP7vFtOIfOgFT1hJm
	 SOc4RMQMpMtqzLc6M3ED/S8EQ/hfz1GHqaWsaTBoedB4sGcNeyzDu4WAa2oh6kk0/Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=santannapisa.it;
	spf=pass smtp.mailfrom=santannapisa.it;
	dkim=pass header.d=santannapisa.it header.i=@santannapisa.it header.a=rsa-sha256 header.s=selector1 header.b=zTwGxShq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.129
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11023129.outbound.protection.outlook.com [40.107.162.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E04606A334;
	Tue, 22 Dec 2026 20:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01E04606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=santannapisa.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=santannapisa.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=santannapisa.it header.i=@santannapisa.it header.a=rsa-sha256 header.s=selector1 header.b=zTwGxShq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UDXLXw+TdMWJuMGPfSDkOIbH4hQN6RcCRGEFs/ksjY3yuylTgNrmn1LcX8tw5SfZ0sIOvpehuKmOUK8WmMZXVuJ3X8hvW60FoTPFzRI51OkRCaxC97EYFF1Jr6brxBglRgtYK+zpCjftDDrC44DpqXGl0uaxunPQKJpiY7rqPaQ6QcuDpWn/6Z6zNUYS9CFNARHSIqhP/PXQIizUZtvDgPWCnqTPgvAQl+2DxistO6yhi1Fp7jladOAgNxm83AROxYDzrI2pgyx2WYrHJbYQII9v3HKDiwjVG8jbMsb+AatGEHvimAOQSjx9mrnid2zuvkVdVmTZX7KrHi/HkeN6yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SuJAZ9LACqd5PmvL+qw0YbXJwX2EvqeL8xXjRm4s+ZY=;
 b=cTKU8XbaxKjBQ7Jd63aMl0Bo126SlfCe3ASMo63VttkggQGAarLxdrbU/167FxLAulOvawRlUV/oqeG/FNYZwnGP0hPJGqNwxVriCN6tFnhEP4UiuNsu3FQuyBc2VcJTUCHzkktD52hWMIwJme5wVqFlK2iKxsNdFgoKGvRuXv/9u6ldTX00PxrH90DgeFt1PQ0Ypx+cfjFPeQB0cBeZGbP9Cgl2weXTRzzSfI5PxgKzbRaCH//N74KFs8BatL7Lb8+zf3S2l5mN6QBgITzPkpsiYsyl7+z9AFU2gEAtyy7yvSKEHbRrkOSp6Hs6cFR6RsFF9H1faY1tulY9mwkCdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=santannapisa.it; dmarc=pass action=none
 header.from=santannapisa.it; dkim=pass header.d=santannapisa.it; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=santannapisa.it;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SuJAZ9LACqd5PmvL+qw0YbXJwX2EvqeL8xXjRm4s+ZY=;
 b=zTwGxShq1OX2qL/h5GHmL1C/W5sK8FjGfr2AjSSRQ2e2+LNsXOP34dJ7hcdLu6Virb1aYO2nCEHqfUX6reJbsx21gonnpmW1nmfmVlmWk0g+j1pzSKpsmkz/LYp5+nkgRzWZIiHOXJ4yVCfm4wjspRSb9MroPcvPKa4rFJ0pzJk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=santannapisa.it;
Received: from AM6PR03MB5959.eurprd03.prod.outlook.com (2603:10a6:20b:e2::24)
 by PA4PR03MB7053.eurprd03.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 20:50:37 +0000
Received: from AM6PR03MB5959.eurprd03.prod.outlook.com
 ([fe80::f70f:3ee1:8d7f:135b]) by AM6PR03MB5959.eurprd03.prod.outlook.com
 ([fe80::f70f:3ee1:8d7f:135b%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 20:50:36 +0000
Date: Tue, 22 Dec 2026 21:50:34 +0100
From: luca abeni <luca.abeni@santannapisa.it>
To: Tejun Heo <tj@kernel.org>
Cc: Juri Lelli <juri.lelli@redhat.com>, Peter Zijlstra
 <peterz@infradead.org>, Yuri Andriaccio <yurand2000@gmail.com>,
 bsegall@google.com, cgroups@vger.kernel.org, dietmar.eggemann@arm.com,
 hannes@cmpxchg.org, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org,
 mgorman@suse.de, mingo@redhat.com, mkoutny@suse.com, rostedt@goodmis.org,
 vincent.guittot@linaro.org, vschneid@redhat.com,
 yuri.andriaccio@santannapisa.it, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>
Subject: Re: [RFC PATCH v7 00/29] Hierarchical Constant Bandwidth Server
Message-ID: <20261222215034.53f458ce@linux.fritz.box>
In-Reply-To: <492f1121c514b813bee596c1c3b40949@kernel.org>
References: <20261120120659.2e902463@linux.fritz.box>
	<6fef47e08a37079c08806b3c57994778@kernel.org>
	<20261120212418.10221f2e@linux.fritz.box>
	<06f4c157677f99fc5386dba4c9d68cd2@kernel.org>
	<20261123084345.4e24e3ca@luca64>
	<awQTy09VbrDn9RpA@jlelli-thinkpadt14gen4.remote.csb>
	<20261127114828.GS49833@noisy.programming.kicks-ass.net>
	<awmVSkc4T0AuFntw@jlelli-thinkpadt14gen4.remote.csb>
	<4f3afbc84c522f9477d62a35ad01d5a5@kernel.org>
	<20261130133822.GE2668564@noisy.programming.kicks-ass.net>
	<ayJgEA5IxvxB0KM5@jlelli-thinkpadt14gen4.remote.csb>
	<492f1121c514b813bee596c1c3b40949@kernel.org>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.53; x86_64-suse-linux-gnu)
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MI1PEPF000015CF.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::609) To AM6PR03MB5959.eurprd03.prod.outlook.com
 (2603:10a6:20b:e2::24)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR03MB5959:EE_|PA4PR03MB7053:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4d9a3d7f-c720-4624-9021-c146fb5bfa3c
request-id: a945dfab-6330-44c9-8c0c-08df606d3afb
X-MS-Office365-Filtering-Correlation-Id: a945dfab-6330-44c9-8c0c-08df606d3afb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|786006|10070799003|1800799024|376014|7416014|22082099003|18002099003|10067099003|3023799007|261026140227099003|261026121527099003|261021121427099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	Uo7Sll2MNOs37HPu6NlI3NEsQSBNVegnXCzRLP+K2xeClaN3rURlOtg4vr+nwO+ZVnVZdLDINCyYHuEOEjhBmVkQBVwxv+NJE4TNajIVXPeFMYNW8aWR0SfbY4PR7b9lU1TeCeAP2ikY7pkzYmJNltQVewIKwXqzgeZ1EwYKO3pzBz1DFYWMpznLNWaJ9js3YSRBdLdrgPeaqfZAsccMbr6XrG71GCuW9mfwxi56LeH9Cvdr/zuJ6mKLEpkGp+C4C3L4XAErWm3qwXsrJWX/XmA6Oy8l76TeHx4zmvCppazVNQ4GqrcaoN9FlVVsEb0nq2BsiATUSd6nJu1DdpjxIPlPkHKA/3oOv/bwo/EQPkwqiLyVEOaISOCjHZJKWqvwoc3xHXvJ0BiIQ4/2GOTDn+Nh+p1xqBVTT9QYPadiQRCbqDYU+KcexOxQ5/JKUqMP/uR2rNCg5UCDlCwsr/La351XG0Zs2GuzNWkyvJvWofnXlolwUrGeyqC9D/GxFFUXTjokO9c5olxZP2ydAX0p8wC6+yV6HjVUAJWbMpDGflORLfy9e1FOGMfW3xUV64LQiIHfoCpjg1E/Wy1lLzY3r4KAS8lca8D9YGyRBO8O6MHD6ZAZXlIy6UsV+Eh5CKPwfT9m13RA/A7I5pU2ITwbCot2d802Lp831rgNALG1Y5E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(786006)(10070799003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(3023799007)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IVW99sxr3Y8a/KHlQff/Y8T5iReOsJc+hcDEhYG7VLRAxqP/kCEo3JvB6fiH?=
 =?us-ascii?Q?H59gB8te5hJAuPfPqeGqzr/EhjVwpyUKCCDW0Lm/2bOXMJko4BtFkkITbitc?=
 =?us-ascii?Q?cqK9rto2PAhECN8k84SpjD406U7jcF4Z8b9XyD8LfqtOcoDIv/i/OvJD/6ng?=
 =?us-ascii?Q?Z0qnEJFUJgKVu60TR9mN8HJdk3BWkNj9mJ7H67opGBd7hgJiHtiF+ARknbMm?=
 =?us-ascii?Q?kXGFSCUmAUrXEsawB0u4GvQU+9eF5wtG/9fR9wISgGHIFkErWiFVJ31TjN7G?=
 =?us-ascii?Q?0ayUvatwyqDYpXa3wxOOl9Xb+Z2LDW6ojXGSnsGcJZpeGx6JcdHT+sAjDC3k?=
 =?us-ascii?Q?STIeRZ+Lt6mA7LurdDESVBSSvm97kKgk3jnC0TnUA0BO1BFzrOILvaG0uGyD?=
 =?us-ascii?Q?RWeT5KtDm9B+i+Tui5NQQi5AAxWJ4c+mJUe/jS0djpjyi25N86TdMfElUE8h?=
 =?us-ascii?Q?pSltt6wpeZkn7mdtxx3LiRivyFVe9x5SR5PP190pNgLMY4TatpJDswM8Wcgu?=
 =?us-ascii?Q?tcj1ln2hvEtUci0A268j5GDfjKf8sqEy5GJlk3CLi3fft6xZa6G5Zkl79Kqw?=
 =?us-ascii?Q?HyG0FGPAK/G90B2GCB9EdRlvV+02mSUt6XDX9lwHGGq2y1rIMKacihdsqaEY?=
 =?us-ascii?Q?5J9McKXlcNi7CdjIh+fN8zxHPNLcp/toNE4n8jTZyUYP/htAZJVEuAnDN9/l?=
 =?us-ascii?Q?v3lIqkSq+lQ3jIX3k6iYCiCLHyNXVvyTIjnl5PulqxNz1Jvf/zMtj3JMbyab?=
 =?us-ascii?Q?Bqub7r+evPGtVkOGd25ukqw0o9E8ntj+YhvSQGRidIWYTj2uIeXo/LlRxkj/?=
 =?us-ascii?Q?HX/ZP2g7K12wLV/vUib/5PyeQTmisePQp1P0RI4bULRM5aFWTA7C/b/Rmyre?=
 =?us-ascii?Q?Q4LTqU8H0ZTIDdeVU8jAmMTwLJrzfpNgkFO0HvIEWG9Dlr0uIY4akGg/xgq1?=
 =?us-ascii?Q?lS7ggnE0oXLAvQHz7xigsl52fZcjOzuTvv1a/cJmstRkJt8BfYUMksZphJFZ?=
 =?us-ascii?Q?gJFOrdWjS309pzXqs0oRNv13ilWsZZ3bx+oKHtHwsCWNsu4lAKvguBJeU+2u?=
 =?us-ascii?Q?HRba4VK7REbhj+oJfRzrKM1ipgEzFsCWouoV9dFmMTudxxYXu3KhiaVjA0fm?=
 =?us-ascii?Q?sroKatO1XiEEtcJqQJsM9slWea1iLAPF1m62j5aujq5w58RVd0f8XYtRM3Q+?=
 =?us-ascii?Q?Qg0w8RPza+OeWRVHPFzTVg5Il6Joa7/qTjfLsfq5LeOtV2RtazVSHu/Wj1uP?=
 =?us-ascii?Q?rSC8DS0DNGyip9sAfS5qJ7JbbDOANCt6xWf55oMWPubZe3HbscPXQ22rKN1W?=
 =?us-ascii?Q?64h7fq7kd7QhEBAqPIsOzmdP6Syf3DsFz7/zM67+6bLZ5A3FcMW+eF3v31je?=
 =?us-ascii?Q?v8sXYL8QNgPQ9XUJ0A9t4W+OR3n3IGGNXIsz4gTK/ym5yTm+fopt5JXDMNXa?=
 =?us-ascii?Q?lXIndkSSlWeGui60xL8Fe066mK9wY8mWATwC4rLIsjwJN4hy4NIKjPkd4wKw?=
 =?us-ascii?Q?4cAqjdc+Vpvu7FB7R9QfeoKpqCw2Vjy0nX1yy9Y0bm3raeuDF9+HwY+2tV15?=
 =?us-ascii?Q?aM4cJTko75FNGZTYDQ04OD9cKNbI51c/mvxoxizot8BlyYrnK7omPP8VBYUn?=
 =?us-ascii?Q?VL/vDKX6z9NDEr9UQObY7MA2xVoYDSUCickLR7O5KHwILg3/Au5JZyxJkwax?=
 =?us-ascii?Q?GRqiR634hBnr10igUTtsu420VHvGL/AsDZtOMgJ2NKM4IlnVF/Z5BL4atWHo?=
 =?us-ascii?Q?4zrnYkOorcuIVCce9RBFl+f4JSzskgfinkAB+bzzO31VX8q5qLhiac+z2X9g?=
X-MS-Exchange-AntiSpam-MessageData-1: 8tAsWjIz24kY7w==
X-OriginatorOrg: santannapisa.it
X-MS-Exchange-CrossTenant-Network-Message-Id: a945dfab-6330-44c9-8c0c-08df606d3afb
X-MS-Exchange-CrossTenant-AuthSource: AM6PR03MB5959.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:50:36.8563
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d97360e3-138d-4b5f-956f-a646c364a01e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9PpqVZmWxYYpcYs5h7MnmD5hBru/cP/FKpL+LRQ5pY9MlwidymC3Fz1OZ7CE45Y889NZt3LieB7AQwezmwUC7c9kVrywloUrmm6ZBdkNwL0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR03MB7053

Hi Tejun,

thanks for the feedback! I think we have a plan, now :)

Peter, if you agree the next version of the patchset will follow the
interface described below.

But at this point I think the work on HCBS will continue in new year,
after vacations... In the meanwhile, I wish you all a blessed and
peaceful Christmas!


			Thanks,
				Luca

On Tue, 22 Dec 2026 08:30:24 -1000
Tejun Heo <tj@kernel.org> wrote:

> Hello, Juri.
> 
> On Wed, Dec 16, 2026 at 10:55:28AM +0100, Juri Lelli wrote:
> > Yuri and Luca are waiting to know what to implement for v8, and I'll
> > have forgotten all of this after the Xmas break :), so let me try
> > to sum up where I think we are. Please correct me where I got you
> > wrong.  
> 
> The summary matches my understanding. I'm not familiar with the
> scheduling side and am only looking at this from the interface side,
> where I'd like to avoid ending up with the kind of problems the
> cgroup1 interface had, so please read the following with that in mind.
> 
> >  - per-CPU admission. Cgroup servers are added to total_bw like the
> >    fair/ext servers, with a check on each CPU that what is pinned
> > there fits, i.e. Peter's "give each CPU 100%, subtract the per-cpu
> > demands and hand out the rest to the global pool";  
> 
> I'm not familiar with the admission test. Whatever works for you is
> fine with me.
> 
> >    Tejun, could you live with a cgroup being either "max" on all
> > CPUs or carrying an entry (possibly zero) for every CPU?  
> 
> Yeah, that sounds fine to me. Maybe it can be expressed with a
> "default" key like the one io.weight has?
> 
>   # cat cpu.rt.max
>   default max
>   # echo "default runtime=0 period=1000000" > cpu.rt.max
>   # echo "4-10 runtime=400000" > cpu.rt.max
>   # cat cpu.rt.max
>   default runtime=0 period=1000000
>   4-10 runtime=400000 period=1000000
> 
> A CPU without its own line follows the default, and cpulist lines are
> rejected while the default is "max". It's close to the default and
> overrides that v7 had, with zero as a regular value.
> 
> > 2. Does the bandwidth follow cpuset, or only cpu.rt.max?  
> 
> My preference would still be keeping the two independent, if that can
> work. With the entries naming the CPUs, the bandwidth is admitted when
> cpu.rt.max is written, so I think the write which would put 1.6 on
> CPU 2 in Peter's example would be refused there.
> 
> AFAICS, not every change to a cgroup's effective CPUs can be refused,
> e.g. the cpuset controller being disabled in the parent or a CPU
> coming online. If the bandwidth follows cpuset, those can leave
> what's in effect different from what's configured.
> 
> Thanks.
> 
> --
> tejun

