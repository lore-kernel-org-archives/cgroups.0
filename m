Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798552506;
	b=HnsTEowGaGJfOeJr9ibU8IzJJYzya82GCdsJ4cL+YqvkE7uz6uZuAnRSY+Lq1L34MYxX
	 S+0it9QxabM8zZF/EVrKuDnHM/cO1SwpaQ5IxQNA0TmwdlCEAm2J7BtUV6VIcmzUTvxl3
	 nQKWsLbo8/PaJRjpiACSOGAQVAYw+wElKsLTKFYKhiqiIK1XNCPXRI5n701xrDBR743Jo
	 +27GrcQm8TgZw7hdeeCDwXjwkjpbcGT/4BURDz8YDuabjlD0oOy4fZNHjkZGue8iK2lty
	 2b1R54YwWABGaWTpv/1YU6vz1cz1n4C1UmqQ40Jljv6IorkCqV1wKSdzaXqgR9Ptonw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552506;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis;
	bh=GJ8+oI2jVcBbUO5GzxQ+d/BgM+tY9OJE0sCSidtGpJg=;
	b=OGMfkXi/z+kiAAgj+dOm6LAYomSNCfAVWGlwu0y6mEt+Ny5AX7JM1PLTh6EjC0mUo+pr
	 CS9Akq5jXV5f0qsHbOMQkrBCxkHj7lGGDIBNQtvo/xVYgxsCZAyycSdbz0KREyNBNPJeM
	 hzSUahrcno63rP6FaQBp0DquyZodCtqIYUt5iIk0Toy2I8qKawNAkUdWtQWruRzqJ7y5r
	 iKnSV5gkxiuLHeRn+VF21ukA9UDiGZZyQAIojsWaueDjoxWOU2ep/St+W0TYXsgtpjJhv
	 aXlhXAvffErrDWy+ZZz0yPceZaGMGMp9An+JU/1XcbdOWXPH3qOoqOES4bx6CDrgy8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ob09gUR6;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=nUVFcXuj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D95CD606A31F
	for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 13:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D95CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ob09gUR6;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=nUVFcXuj
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBtjW43222331;
	Tue, 29 Dec 2026 13:54:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=corp-2026-11-19; bh=GJ8+oI2jVcBbUO5Gzx
	Q+d/BgM+tY9OJE0sCSidtGpJg=; b=ob09gUR6atKEVpGDj8g7HQ+Pazwq8Wp4ah
	0bHmogTRlz65m17VsDK/IVAjGTuKXLw0NAU6nl1JZ/RFjKDEPznXl9N+zxDTTmi8
	nE5HagRer0Ctov1YzwdKBw/y7fH4wODOPH8FXgz5ObB7sIjD6Pty/Wc2aGbPm1tk
	+rvDG0yCHrTyGg1myXrzCsnlpUcXpgKvh0Rq2Ar0nkuVVKQEUiaLxEeJaH640ZTV
	GHgYbBgY7EQ7Q5GeqGIXt9Bc9Sz/qmOrxBhEqwWQtnSBvMfZVPYe0qVmYEsaF3Vq
	iejMieDv1nznMTtn6K0laU+Wzp7kNNzrPqvD2q87Dx9VeSsGO6mg==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt4g9as37-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Tue, 29 Dec 2026 13:54:43 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBdCcn859259;
	Tue, 29 Dec 2026 13:54:43 GMT
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013021.outbound.protection.outlook.com [40.107.201.21])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jv9pn5t2d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 13:54:42 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lUBjFeDfxvchYFRTPn7LJ0nkFOHdBEESA9R3ZVnFGGohBQyQeuPeCVeMt5Ws8rhXv1F5UV2NccmFgOKuBnyPrh2FWndkJWEM/ibBvl3r6+E6P0oQX5UowKolCyMBWVfy8hjVhNTXYDzJXdH46tmEthtscHxv9eYW2yaZI9I7XwTe38bDNehvFYwV9Pg/wCAKgKVQySx9a9IagBdtdWjHEDhAYOT6YF3j8cxhCDSImHuMSbKraves5m3oVYGGWR2ufdTp3GlLtofAzv9vTro1eyKIm+gFTI4XbkfTiXbcb27x9GQk7j+hxRUrYviyY9Rk8KA6km0PaFf/A3T0lSMOxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GJ8+oI2jVcBbUO5GzxQ+d/BgM+tY9OJE0sCSidtGpJg=;
 b=SEUfN7W7ciYysVe+sNA97hGmh8r7m7UzpeDmeREhHQnIgOei8aWwmdQxV5mpNNFN/mV9Twey5SAYyOdfxR8Fg4IZj2f69lMKWQuHqZg56T/S44hpixFW+0Ti9dEpa/C0L3vZctU5i+DFFJDkbyXg4AUD+N5nxhn9BWiJNljrepZg76TFVXEFq6+Jgf/+IiCCO/TG3czaxsf1YlnxWaLwLn1VByGbHv8gpIJn6+KIJhksQNGl+AHD83M5lkJDpl6pzDwMITkWR5xXSwPlfMklZY5zbTAXeWuyBMK3edAM0xx+jqPAa64klsSNsEzKfYt6k3qCsvDCjpWyxatBzoVgwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GJ8+oI2jVcBbUO5GzxQ+d/BgM+tY9OJE0sCSidtGpJg=;
 b=nUVFcXuj6nfAADgAmTO2RW7od4I6H3MiEhTEqeerTZphxzESkJQSlYx9gmsp8S5gxu+Jiksi3LNNzp5aMO1V9bl8vjoIZXbyino+YLn/eNelN46MeyfFrY5e8ySOPBfWy9Jq+ojQF5bP4z8C1l2HinknoQGmVz39PaDptHu+YRg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from IA4PR10MB8469.namprd10.prod.outlook.com (2603:10b6:208:561::8)
 by AT6PR10MB567615.namprd10.prod.outlook.com (2603:10b6:170:115::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 13:54:38 +0000
Received: from IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d]) by IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d%5]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 13:54:37 +0000
Date: Tue, 29 Dec 2026 14:54:35 +0100
From: Gregory Herrero <gregory.herrero@oracle.com>
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Waiman Long <longman@redhat.com>, cgroups@vger.kernel.org, tj@kernel.org,
        hannes@cmpxchg.org, mkoutny@suse.com, peterz@infradead.org
Subject: Re: [PATCH v4 2/2] cgroup/cpuset: Serialize partition reset against
 writers
Message-ID: <azO7mzPuytQcM7q2@gregorys-mbp-2.home>
References: <cover.1797540207.git.gregory.herrero@oracle.com>
 <cover.1797622375.git.gregory.herrero@oracle.com>
 <20261218194531.43814-2-gregory.herrero@oracle.com>
 <6e60684d-efbb-42c1-b45e-c292062a38a9@linux.dev>
 <6ea85978-e1bd-40de-8f5b-682660da93d3@redhat.com>
 <eb1c669c-a099-456d-9e86-3f06bdf2d5c8@linux.dev>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <eb1c669c-a099-456d-9e86-3f06bdf2d5c8@linux.dev>
X-ClientProxiedBy: AS4P251CA0026.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d3::15) To IA4PR10MB8469.namprd10.prod.outlook.com
 (2603:10b6:208:561::8)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA4PR10MB8469:EE_|AT6PR10MB567615:EE_
X-MS-Office365-Filtering-Correlation-Id: d823d3a2-27f2-441e-8fb8-08df65b3471a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|56012099006|4143699003|18002099003|22082099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	0Iab5g4+Fv9M3DGYL+DWxmZD7cb605lgh1wHmLky7nBsdyMJ6rfc/UG0htqzY1+PIuONDpi/11xItmIBj9v1BSavY3Ct45LG1vMb4CVIna0SH0jIxIQYVIav3ztt8bvdQcitDApZdF1POsGSCY+5MTAfYSQ4bW8WHoaf2hU9MZUJuVi/M9n3EtyAlVwdN/BX32U69ADnY7oRfXehXBv0nfAVG47Zao24uKtRSFB5n9jNwGULKo5J9y8GSGYVaPWghYd9q+5ob/ZQFW3nzmQ5tuIkRJu216X+HCfyww1MMm8O6bbtrB2TgFXcxeDkPXgHX7Q5/9tlAYY+PNuFlo4lpavHDj6z+QL6vU256Prnr8gWscRrg2Pumn7vzas+z4hCWxSYjA2G2PZT/RI8lZplyvahzXoG1MuyiwwnDB9IKYvb9YvRFabMMUhyQ4rl0YPjdUSHVOqgPYVVDAt9zRBlFwdV6HOM2jP6hgMGX7KYjkpYsbwBCmKvAnQJwG+LoU1q4Hi+2ABpskF7lLCzZm82hrKoxp5GMPhmAelJ7v2Y2QP3UiE+1D5RXb0HPfxUaDU8+i6zOgWH818jmo3nwjZPxw3BMMFiGXD8R2L6SP8IQaPREk/oalB0k87SaN47aUOvaEpdFkMGoYOnSXtA2R3lZUW0ScpwZzYa89/GNe4bDg4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR10MB8469.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(56012099006)(4143699003)(18002099003)(22082099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xgHeX/b/0WtTQMfl4aqhV7t7ULEotw3JoaQ1JkomV77u2sDfsLYu0tW79aig?=
 =?us-ascii?Q?m/2b43E2HZBAhicPYqitlyQB3/aXYgnVXj/jDzKyWVUc85RMUXwRLIpYe6iW?=
 =?us-ascii?Q?k0ZD3TNHLC0mszLFvEyfu9fCdrI+bcnL0JRTvxnovTJ2KpCYqoF0pw64iwpM?=
 =?us-ascii?Q?mMSVDwlIYfaiihnrOhZ/uC9S0o2mrxVyicGARZbP4qLsvbHDTc0ktr+DyWn0?=
 =?us-ascii?Q?J1cRN3iY+sd6uN8DGCuW+JPX1JssNaNlXk5vv6bOdg7Z2siuPsvxzfMqDzk/?=
 =?us-ascii?Q?e9wvj2F0LZfZMSqkqcbAORipX0tpYTbUZdAEARRxOtJm5OijSfOl/OtNtuOr?=
 =?us-ascii?Q?7yZ8eOqGwOg4cYRR4eHbdTFUOdIt78a1VAI92Q/J8J6a/mrVD25SxT26mDPt?=
 =?us-ascii?Q?FEKAlt4qwuBtOBGdRPMVvZswm/FGgZp29P0DerOZCvyc3U9JfIC8/0Yam/Bg?=
 =?us-ascii?Q?EbLT/LZibl0FWvvF1ImcqUTYbdhv8kREVU2PYxr+Wl+rC3nYMq9yHhKN6Nry?=
 =?us-ascii?Q?0n3pexVHnLYqyhFkyT/cXsXIJvl8D7WC9xNz5G9Wf4IYK6fy6VgRg7Fz1QM0?=
 =?us-ascii?Q?16hPWvLrEy3YGnUrwVStCXPnds8gu6pvP/qirxFLgvVTDHa+8JA0knda8kDj?=
 =?us-ascii?Q?veBiHYNyaL80RstgDFyg34y1oMxqtAe3yMI8UYq4cL2osL7grcpui0bSFhKv?=
 =?us-ascii?Q?+kQ7O1mMYNJjNLhjb+AtPEJ90fewDVNRk57x+KJGbXXvF/a55MJjx49/hGT/?=
 =?us-ascii?Q?G2HveD96C9c2U1PUe8isJNVTfua1JZvMDwVOL3o77K1futQEAkRSoajgR1KZ?=
 =?us-ascii?Q?iTXTDe8nDfhrTiH3XIVBXdWngwiXpmtu2fHBqT6yaPQ76IvzSlFpJMx12kwu?=
 =?us-ascii?Q?ydDg/ShF4GlGeAdOPK8oo0D31QwOmFwMod4XJjzTgCxpRLt7/egpP4QsEU8G?=
 =?us-ascii?Q?afSnPZAigTeI/4t2u4a8iaM0anbRRfMixciWkgLFuOky4GGM7pJKF/R3Qh1I?=
 =?us-ascii?Q?UVq+uAu0XZdbTPgGy1tC6JCFcDuyBTcEv+uYooSZTssBQVGEtWw3J0wADSgV?=
 =?us-ascii?Q?m9gbErTHsbb3SuLfq8pls7VIM/9/IH+ba7QMQW+JRHZ4OWf6HIRNqFyVCMsp?=
 =?us-ascii?Q?OLRVgxivCwXR6fXDDtEJsycDaZt1nOeIlCgsU/3kGTPEFVwSy9Mz68WgfrFb?=
 =?us-ascii?Q?1c5n0rZrf4odHBDT+2KIBPEzlUwmRgNNl0hRVvAszXKp+SuGoL+nNp8VuIPA?=
 =?us-ascii?Q?V/FZmmJm+qIDvQDmpaIK91aQRT8eUAILfHSWE4Xl4VOsh9Mv+m5XxBXVnhCP?=
 =?us-ascii?Q?vhPy7C5wtPBk0xAWAFRyHMxFGzlHRhxhJkSbfMzm+M0Ao45Aop2ackNF4QcO?=
 =?us-ascii?Q?VNnkzWtDKjbBc51mzwcLkccTQt9meXn1BdxMMhk//byMQiEl6so/igfkK+JH?=
 =?us-ascii?Q?+cmJ5Wi52wTnvzmwyc0uB1LWgGuUsYnic5cACafyFdziQVb79samyuiBV51R?=
 =?us-ascii?Q?wxXyn6NpbC/SmCn3Iu1z9qytDc26+P75RRutGPH7H0nUPZtPMNzkBcXn7Lw6?=
 =?us-ascii?Q?xVw71qCOogH1s+HdnTxuqUNXO262WixQ7jd8JdqPPmpyAVvkK0ojGesDqGzI?=
 =?us-ascii?Q?GfRji+1CPInr1cEx1dlJNESo7fqUqjhRG64jP+G28VA6TMaJO+LV0DYO0our?=
 =?us-ascii?Q?RWbFkwyrQzZOFwm0+4zRW9t0oI/PFuq5ee2cOB8Zqav3jIOg6kGMnKMhlgKC?=
 =?us-ascii?Q?mvVwGeTkdbgjcCXTJ7b9/GfvIj4eZHw=3D?=
X-Exchange-RoutingPolicyChecked:
	RZP+OnRQQFk2NdDs9OVjM2b3SH6kV2un3Umx6JurWNVYMVTSDrT6nOCHtot6/sx5oir7C5cBJfss/K+k5oHFKZqm4A6fy+rIGUJ6Ul6M6zC3a7GFocC0817Q6Zbw4G67dHeEJ1sDeGFTN8zMrX7nzHJyW27j7PShMEjNXm8tgcN5KBpAPN4+voLtf8A1sIxjDjVQVzOBTuJjkFL0KHOYXVvXDFW4IWuPUQ1hQMYmfLTtyO3Qdni6fIH5nvsz2g76ULu4S62dbbzDXBCJb4NYLJ2/bpFmVv0YqYWiMYmmb0dtB1Ccl1e9QOa7Jh3hA0zHL5meGLIf4138YDT0g3jW5w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	iDxfc/d2f3Fj1y/2PoxHhMnGov15agKb89zNE7p/InkkA6S4DnK4vYpbEFIrr+stmBuGLK/djlwCi0Hc9D0iHENOQCn6kl+qWinPM7MTJ2n5Rtdaal1TfdDhGuCmJ+Go8aMPT/2DIf9VJsNXUJ0FIPAR/PmX8xWkT5KMFIATICzPhnc3Y0R4AttTCoRxmC+Vu5kUcrzLwKRQA7HIb2nx+ceA2qaACWP11RzOLAroCyD8aQd9RxnyBvDNd7QvfnmvqFEUzg0yZSuZmF5dOI9Gc7EKhSc7178PglnFYv4Puk05pIbOBiW+GfrjtT0bbftAOtB2oPkGbjV856ugUqI0bG8ofHF8Z2p6Ko6jiWqyQFRFJwJGN8IictM/+oZXy+I03V118l/9gmz2V+UvJMTn6olq/Z6UAh0C2b4HrFXt+DfAeyyY9SUCCyEwj06cBB4e79Mngj2nHJROv9iOGcZkyhc0LjWeyvGd2X1z6xfJfsU0n8MBZx6tkmm2dmUEEc+tuXG8jrp7oB31s5lLDnH/xXu8XTn8Z2VFo2mZZ7w9TegZSR5OmcgHPjSfmsWEkS9KRXPrDt8X8+AGcM85VUffRwgsDdtNFYvZdxZdla/x/nk=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d823d3a2-27f2-441e-8fb8-08df65b3471a
X-MS-Exchange-CrossTenant-AuthSource: IA4PR10MB8469.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 13:54:37.8590
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uO6IWAT48z461t68WZXQBiw5bMUvX9f75F6yMMLkrIFsUxf+3Ch0rUA1QaDqbq6Tjo6b+JmSWfVmPkCepxHfT4pDbYHTFpawpx9/qVAibts=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR10MB567615
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 lowpriorityscore=0 bulkscore=0 suspectscore=0 mlxscore=0 phishscore=0
 spamscore=0 mlxlogscore=999 malwarescore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290055
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1NSBTYWx0ZWRfX6YcUsUZeiQJ8
 DyTXefOECjR215/2wQ1f/+prmWBeUp6N3++c/zQkxG2CKzLe01se2s8fFChtZzD43zxJ4/lZLUa
 J8/Y/wp6oJ9kHp91vUmESbi5+KZmab+LsQVCOeh7vspBErJh3HwQ
X-Proofpoint-GUID: MHnm42_UaPvMSkYmPBkthRc2vCVWdm3L
X-Proofpoint-ORIG-GUID: MHnm42_UaPvMSkYmPBkthRc2vCVWdm3L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1NSBTYWx0ZWRfX6LbJgT9dHZzj
 uihnz8aiTiuQOBct2X5wBQtu2LNYvhnEfL1ybxPCt6jCu1GdEoJ2QrgXxAqRZPpy4I8vZnfC1W3
 H+vbWHEzkQTWB+e9OERbd8zao+1IKnvqpTSf/Qj9pVPvvETD6/Wtq8NYy7Jas3ZxmWFF9MJhZ/I
 M0Z0Qz7IBU8bwpiAWH+Jqpv5c6t8HdjKXG9wSAGUSJQz4dHxBWrCwVrfMY6qIkUbWLO96q3pzvv
 yJkSI0jLw8F6YwiKFwI457U5KdCgaByFtiu+7CoxHscRk3E7yCytctT/guAsxkqX+vJW3eYisaA
 CkclepyX+84EglKHU5GO5c8EZ104C8HLC8DMhZzs7YwPnozGXliJP3wSpOEoYUhj7MPt8B5iMI9
 2DjmqWKC2PjovyvuAdqCy46ed0eKPZiexpJ59UnxslDZJmCru9pvT94KLbpPSGHu3257TR6cTOF
 VRMApaqrwYSKZL0NtsaJ5irJDGHM8Imzj7PvoFn0=
X-Authority-Analysis: v=2.4 cv=Dd2COftW c=1 sm=1 tr=0 ts=6b33bba3 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x0eKOSpe3m1H3M0S9YoZ:22 a=XDiaXd-shqeZUV1XQuYA:9
 a=CjuIK1q_8ugA:10 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf
 awl=host:12035

> On Longman's suggestion of reversing the order in kill_css_sync()
> (setting CSS_DYING before calling css_killed()): Gregory, if you're
> willing, please feel free to try that in this series instead of
> adding the new CS_DYING flag; it would need some testing since it
> changes cgroup core ordering for all subsystems. If you'd rather not,
> just keep the current patch as is. Feel free to add:
> 
I would prefer to keep the current approach as it limits the scope of
the fix to cpuset and avoids changing the ordering in cgroup core.

> Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
> 
Thanks for the review!

Greg
