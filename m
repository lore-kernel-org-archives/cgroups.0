Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797586138;
	b=F/2CRBNP8aGUwc4CWTq6Ov66U2mxrxRgSuJCrTysV8FX+f/VlKyD+llmf5Xir0Magl4D
	 8M8egailiRGncaSPGYTx0DCGg5D+bdRNccG1s5Q6smgyNn0MHAm/QzWoYrxeZTqG6jvSL
	 thke3z/n2aaaftmF6mEYLpq/RjWTsddA3IopKuzTsBUyom8THc7YalTMTH/04ZZ4+EKMI
	 Nr3nFrqEKw+qkREi6sKCk26XxKVlGCJfhCbGDe8NzWiv8eVDzJYT0OhnfQsa5o7RXN4XY
	 9cTDk33Gun/sXIwwKysBjbqkh7a8957+cCZnciJinx+nxEsEBZO+YMKEOrsQxR30q3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586138;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID;
	bh=fMrOOb3yCd1ZNmXVc1RT9F/DHG/RR9XropxEKC8de64=;
	b=bPldYMiVV3E776A5y5+cAE884q2lGXYX16JItp795wG30p9Ekf2vJIcPUvJ9CAZyZq0q
	 J0iTudnmZrsxS0o+sBnKMpk8OyvfkNiPN8gwpmRInHe8uQM3paHxKvSfAbkAaaD+oU3R9
	 EMi+Ms1FgMbzAcNYtPAYCy5jZvCkgIfhAqlyLo3HtP8cgqtcWRNtEm8OEcl98BYtyIMa2
	 /jdFZfNh4HWR0Go7r3IsPGsbv3uJnoql50QHwk7WW3lwQ9IizPM+34Q1UqlVqHtbU8B2h
	 S3WUMOce0cpG0IYgWAPsejqCSx66+XsMdPYKIonxPwU6yBx4AOdXm+8rotCcSLMoF9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=yajYNgjC;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=OOKA3Uo6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9733E606A32D
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 09:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9733E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=yajYNgjC;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=OOKA3Uo6
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI8iVCW272208;
	Fri, 18 Dec 2026 09:28:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=corp-2026-11-19; bh=fMrOOb3yCd1ZNmXVc1
	RT9F/DHG/RR9XropxEKC8de64=; b=yajYNgjCiuffF0WdxxyyUwk05KsUtiXGo9
	TbC9FW83/lmorfF+Ysq+IbDxX5pvvC+neOPNZDjshL3M+Y5cqUaKEoeilP3gwiK2
	4U/QZI6dgIEKtG8kO9g2eJgVzgkJix+QxrQl9DA9i6txKmNAe2PfcVasvldQVpqq
	rp01qVO0+maiW/1RSH96Z1Rm9z6aKeYTJLR3VLlZCiirhUpxnwnV6DSrO6T3Lvb6
	Y2Vhen2jAoqExW4A8HHsH5/oPrI3SzuAxi65MIU36Y3BS1vsNTeXkoBnu68MXGLF
	/TJ6mmiIsdQyyAu2yftfX6oHzm8GruUowyW813fpLbHK9mXUjd8g==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyhbt0m0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 09:28:39 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7ORL42798522;
	Fri, 18 Dec 2026 09:28:38 GMT
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012045.outbound.protection.outlook.com [40.107.200.45])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jmxy75s9b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 09:28:38 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HR5JwKZNSTzrxs1mr4onDFEdZIWj3fHDiQt78fYrtsnFDS9Je2rfmZJVHXBkS1FWb6MQ/8dWE0ryWr9CUdoWht/zqvgPeYPDKeZXBMX+QFFkjHjva8c8riWqhKJF4M3uDLcsVUjUHlVDOX0GL4TNtH/sP+c0UBdy0HiO4njm/TeOpGP9HpswwWqh+PUpGQrNqMauGJU7pBNqe0gfmEaGP9Y1svPDV+XgOA7Wk38XfFNjqP5Sbid1V9vC0/JhzwXtMHFH84GiXs9L5U49NVZTsJAOlHitOdsgcL3alArtrj7VCLrvp/cIDtW9zZMd8rEu4U0qAkBOfjNY26pGtW2B7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fMrOOb3yCd1ZNmXVc1RT9F/DHG/RR9XropxEKC8de64=;
 b=Zz2REITjv+Ko3xJDkNNFnRtHK+2UwncFywN/W/hjxgJ434ThoefH5RYdaHo5L9v2v7NAPKipTyG4k5j/0EnmDXPIGHJG5iDdzyv2XoNLM/pkQXx3ni4PTTpFitreu0DxgTVm5Wq9o8YkFyEoNvXV+hi0XX5rmYCbynAzm6GDXjlzdzvoMQvpp2yVmvBwhoZWGvNsHLsPQYAjzXMz9zpp+iH5laYd8Z92aElds36/TUehweq9BCWq5W0xRd1V0pB+wsStHF8iJK2H8YWKYvlsa1K5rvy63xO6fbXB1HX4fDE1kg4L/I4d0wLqKT42mFmemBB/SFm2viX+iqLFmiZ9uQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fMrOOb3yCd1ZNmXVc1RT9F/DHG/RR9XropxEKC8de64=;
 b=OOKA3Uo659tpyEe97YvWgNLb2XHr5i4Hin+oAHaXvVEX63CesfmGBE0S3u2Ag0J5zSqXH+Qr+tccL0efYkJt6UXYmuC1LLFPZgFO7rAm2scayKN4gdPfpA7cF/FGpw5mLyz5qJlbcyxuYJSJQk9rbjW5CD1ufTPXcB65O2IqNWA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from IA4PR10MB8469.namprd10.prod.outlook.com (2603:10b6:208:561::8)
 by DS7PR10MB4943.namprd10.prod.outlook.com (2603:10b6:5:3ac::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 09:28:36 +0000
Received: from IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d]) by IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 09:28:36 +0000
Date: Fri, 18 Dec 2026 10:28:32 +0100
From: Gregory Herrero <gregory.herrero@oracle.com>
To: Ridong Chen <ridong.chen@linux.dev>
Cc: cgroups@vger.kernel.org, tj@kernel.org, hannes@cmpxchg.org,
        mkoutny@suse.com, longman@redhat.com, peterz@infradead.org
Subject: Re: [PATCH v3 1/2] cgroup/cpuset: Avoid allocating masks during
 partition teardown
Message-ID: <ayT8wPIEjdbk4Qp3@gregorys-mbp-2.home>
References: <cover.1797322208.git.gregory.herrero@oracle.com>
 <cover.1797540207.git.gregory.herrero@oracle.com>
 <20261217204753.53696-1-gregory.herrero@oracle.com>
 <3fad734d-16f0-43df-bdff-24b09859441f@linux.dev>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3fad734d-16f0-43df-bdff-24b09859441f@linux.dev>
X-ClientProxiedBy: FR3P281CA0127.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:94::13) To IA4PR10MB8469.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA4PR10MB8469:EE_|DS7PR10MB4943:EE_
X-MS-Office365-Filtering-Correlation-Id: 07cd0ca9-70e7-4703-1267-08df5ce94aac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|4143699003|56012099006|18002099003|22082099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vaa3Jd2LAdaMnsXTFz4yz6aN0WXzhezAb9OY1k3CAJxRalfX9MOm971aczc0+o553aHghd4V7iSc1QxHc26VVDk1sM5jVgmqIinGQeRW4K9YGljmXvGNBukjMOevLTLI+hB0B5054MyyeE+MP/hVsqFyIlRJJT+e5bZWtwKzmPCiYieIxFrJDmEQ54J391D/1z+rp2JHV26kC24GcIhmgrldTCVtmb11AdRnSo+Of40ttKIm4ZLun0uKuPQa7W4jWUtI45r+Dm52uxzDn1J+LSID8lKRfnfVFEVy3De7Q7xBpBsUOppQnqPhS1dDfmdop9HwaexG35q1ORowTri4gs27FxEvFygwKTevx4bOCacAAZS9X1f52m+tKLONHD7VlOg5Nz0QPRAWiVgaTAhYmWK4Gnc8UyGyPMpJ9OysLfLjgd72KHEPvKQOhcBWtNhm7s5QJTIjRwOW0+JbJc0YhCcYJqTFb1fj0c4cHT9C88s0026BVEJTUJ2NHWkWFaAV79Z1/+BGpMgJg2DLDj7hYl1KSylDEjLzCsbNUut2vAZflPIzcs/TnnbOHmLlPi6l2WWXKwILxu2QL1TxghPKljV9tC7DCxwF7l0XxvXXLDpF0aWXElCs/bwXujduFMn6OFrEwh4pX9aFUmppZKJWvwZmACwGoLp7o9Y3/asaVTI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR10MB8469.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(4143699003)(56012099006)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4nFJtkyVqbPp261lpt+Cxmkr9gxOdsJlKypgqmRHrbFYq8ZTK2wVWS3b+K8f?=
 =?us-ascii?Q?Wvq6LcFDE3LRbrZuk7N7J/7HMDAe9LAMUU+gjd1JCBQHoP+84G94/YwetjbS?=
 =?us-ascii?Q?LFEXsyCPuX7hyD/qac21+d9ajTmU7aHr8DwS8eT2lxBW3fM/emfzR1EhkJLZ?=
 =?us-ascii?Q?dtWzngfmPmSlG8Vqd3jPCfBPo0Wii0qNnESl5ra+Cwu+vDq+8le3L6RlzVKZ?=
 =?us-ascii?Q?L73zuwnRIjGgWIqKz/ZKcsHgfJhiunqfrh/Lcy8IZM7lOCMgQNDNMoTzP9SI?=
 =?us-ascii?Q?5ily3mYMejrK9rvoo519HC8dFmrxKF9n/BoJ9zNNvXfAT+0nyyELYLywqLTS?=
 =?us-ascii?Q?P14NRDOtoc1QYn/ts3X8JpGRQQsqBjPdSc34C1WTn3En1pMuAesNm2CEPcvK?=
 =?us-ascii?Q?ZlR6u6VhIz6wPdH+nJoLkKW9r4p6Pty2Sq1GGBkwsmER0DvUX3+FzRDwuGLo?=
 =?us-ascii?Q?qY/QLQOhLnVhAZPmHbGScSaQCz6DcZcdCEGocbUTExsvllJIm4P2bzdgbfep?=
 =?us-ascii?Q?JuGGuDJ3gNQ3neJ52fKSYEuafDpIUSZOydTmSnVwqWE6QVGJiRn+9McH2e/E?=
 =?us-ascii?Q?Mgk1/TJEtm6ZDx4Z3BNIkk4nAGMI9tRWR6Cj26mMSovWsXd7JGEoil8yeKjr?=
 =?us-ascii?Q?LtTa+072fVExdQfmwVwEnLO1jOIlivXa2Bt01JrDUXO1QN06EgUxbwyuk+x3?=
 =?us-ascii?Q?TLZ9ufhoyDvdyBzcAPZRt6U01T+rZ3Smqk13S7nk2JiZ8o3mX6DUK7VVbmS1?=
 =?us-ascii?Q?aJ8eDcXOIE/MCyTzajmEt9OOjAQxU0avWu4bpPxm5yU7adL7uSnaKdTeqIyE?=
 =?us-ascii?Q?oHF4xMjECPab5wA5sbL9iq1wFU6CpJZt9eGb1EGT2h5R99hSj1Li2LJWuBWo?=
 =?us-ascii?Q?2dmQGi/1PVKB78osC0XJWi+rTwf7kKQpIcwtr7bsHSBEYaymSaG071Bda8Uv?=
 =?us-ascii?Q?3KANhdQqZdoQmC6beAG8o3m3Cm6t+npQ23o82/VmkB7svwEa1Z1FKVsbBEFp?=
 =?us-ascii?Q?Os303ibHVSVI6OervIwmWWHKaqxz3xL+pgvQ9n72k56ced/TC8Vl+4PVeqM8?=
 =?us-ascii?Q?WZPp/7/TXwuXg88guWGjJlhlqQLrYBVrG2gnBQGY+fiSFKopy3wG1XO2x0bq?=
 =?us-ascii?Q?V142j6Wz1zStLsdFMilJ0q9qoQ/W5IQf8pEeo1oVG4S/4ikKHhTSPI91ORO4?=
 =?us-ascii?Q?LTpAEHwcaN2LCnAaZHZTrTTp/0YUtLgN/Sq36akPRya0ZBDdVIm0bc+rZfNW?=
 =?us-ascii?Q?d/ejSPGRgzIkxaZ5zEqoS9dB1QR5uDAsRbGDra8j6TB0f0Rxut+RsioD7O2c?=
 =?us-ascii?Q?0MkKyFbgTEVnNnO0CFx/bMF1SGqxXmeAW56/+BxKAdS4DgEE2baodsoI4Eyq?=
 =?us-ascii?Q?j857AEhrL+m1urxllpd1kIjWtAWMezCGpoAir5FdGFDpNGidjwcHGRXrPxe/?=
 =?us-ascii?Q?0C0FDOQ/Ta/tfmsrIcDSHFKi4Vfe4KEjJPlL+OQQEbfWEztWeXjLTg2X+hBP?=
 =?us-ascii?Q?IYYcDSzRaWolDXLuHeltT9q/ZMhgikabQDHyidTHbXL6x5/Uu98re9ghkoQu?=
 =?us-ascii?Q?sdWZMl5x6pwEjyebul8yN1XxG+rbTvXh2rYg0gXY3fl1daAWTgasG2eiWBf3?=
 =?us-ascii?Q?ExtPFcmTISODHCjEnIQo6VLFZysIWPQm4dWKNU2+EeAN26kqyoa0wa39rty4?=
 =?us-ascii?Q?Z0Tc11+qxBKbD0DPr/A8rhT0SpyTs8m/4qoub6emLRHMWn8zYnWv1NJ/VKqM?=
 =?us-ascii?Q?g3iAYKX7fCQyn7Ck6XmKzZ8UX3xH65Y=3D?=
X-Exchange-RoutingPolicyChecked:
	IpYpahMId+0/DwVOVNsjDEmJkjKlDxjm6GDQHajOcTx8fZqI47L+TnJN0afEDfg92Pc+/mauRvX47iKiRFrSlaZXsNUCAVAuL5goUmG9mWXeZY5K+O5dlQReEpEkhT1Cp4A7gckEp34YOcE5BBvEDFdS7nJcF9Wi4Lhw7xO12ohNiOjQR++BC4QJ0h1E8N6BkCNTl7cLfOFdwbhoUypLYxXkqjoL615dPsJUs3d9x0sKFhHh9zLofUe1xtBccoLfFNlBOugcc6WVXzBVPZSN0eUg1auJJ52CMialA37zEIsq4xYRzAxFhug0xwjVUr1vc+3NZ3rjOugdYD2YlpxcCA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Ar+nU0X4DrP3MnAo/VDIyHTkJOFjSJy87u+Aa1HxoewmZBncOO0RXQ3TRvYI97PEOOCvHdWjRmV+vo1a14s09G9S0JP9tSsGLNkxqsFu+KxQeFH3itRWMHeiGLenIYdnuUoJpwxYL1TIrWOo4b6894JQsV26aBY9jdrDvV+h6kfj+tcKiCMCh0aRRMd83Ugx5yVuVtCbHTie2hhuM1dAwZ5tSXyRH3L+Ut8PjIqzjE3BkGT3Syw0T19ZadzZhqKHfZbxzgipEjxOXARkRhWRLepCPqzNqmanXsePCd7Wop2RL8l310zzsUColCl3tVa7+DRSqLu07q4QwvVztHSlTh4YsaTCnneES2t7vzqBa4ljkJsLT3+sQAoQljILuM/sXxuEAE4F5k5IynXTBQuWr1ZvZhTy2YpRSZY+J/wR26754T3pZvm8fxVRg0yDYs6PW/w+Xnkyh+I2iIPIsZdk4vSZ6eZvKi2txvGcIdnManCxAnPsVDne7TzRiomC5agReXZSEOQ7E2RfwevkUt5HgJTvdK4tesZTJfAv4tWsKhMAz6PBVU7kzZiSx9udINqq/xQXjkbxi4R/bv1MDCR0jfyafuckGOuXtLs18IAGrGo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07cd0ca9-70e7-4703-1267-08df5ce94aac
X-MS-Exchange-CrossTenant-AuthSource: IA4PR10MB8469.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:28:36.2888
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PkSQnZDiLF6ZrhtzCghFaXbS4b6epn+/pxUJMeMqJ6bOYttUiuPxyVi+tFXDmJYqVtoHkauTNlm3g67HS2/hL1S6qwO/o1ioGd4cevctu0U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB4943
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=828
 lowpriorityscore=0 mlxscore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 phishscore=0 malwarescore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180037
X-Proofpoint-ORIG-GUID: K7KJ2k8qynJ_KnDUw14aL5c63wDplr3w
X-Authority-Analysis: v=2.4 cv=I7Lw19gg c=1 sm=1 tr=0 ts=6b24fcc7 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=7Gl3-_t3PgB9XO-mQDs3:22 a=4rVhorpyGHKjBKfTpc8A:9
 a=CjuIK1q_8ugA:10 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf
 awl=host:12092
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX50xXyaYqsnv6
 lAS4L8c8825WI9Q8/LCjemAb1nWSFC9SSiMjb3iByFjareLPrLjXFhd4WCAFSuDzfmXZ2xeN1/D
 q0oD9mKcfb5IdSDwpTvohAywDCzferC0wHN25rPWUHwcbRYSn/up
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX5o4q+/1NtDQw
 yyGiuLEIFinZlbP/F3/5k7CbSiVkYMJnpsF15gACg669qfUT/pVy4g9zqHk+D1Q+jpPMLzGil6W
 JudTRXeYWzFYx3jOFeGGXvWwnB/IiZ35tw1YN89YZP5LwF/R35q4iMoHiMrj3TNpTgWxQqmrhPJ
 A63l9cNFRZ3yyWS6M7KvEYDEuzAdLW5qnKhL3cjkLDo711762c0THk2u8W51sdb6UBwgMZjKJs/
 9+Rank73FGYQQafZtqwNV0mWsX1SLegEKDFptdJCDeOjNk8RaaxIL54Avar0FxqxTAjc8mYSNF8
 UQ6nCia4MSCezM3y15zAZxNqzwV7pshPwQGb2mqjI9K6tAVxHH72STUQ7tHcACdUA8kmAjIPP1t
 d1Hj4woIomwtdSGGG70Kjv0oqqo7tGKsRuEPNGq58T+XjoxYOBS4pjgtTo2kQmrEqpgA3SVkFda
 f+bwUV663SRgCg/RS9EZxP+5Cb5zyByVaUHqu8K8=
X-Proofpoint-GUID: K7KJ2k8qynJ_KnDUw14aL5c63wDplr3w

On Fri, Dec 18, 2026 at 11:01:37AM +0800, Ridong Chen wrote:
> Nit: lockdep_assert_cpuset_lock_held() is used elsewhere in this file.
>
Thanks, I'll use lockdep_assert_cpuset_lock_held() in v4.
> Longman, this patch makes me wonder whether we should go further and
> avoid these allocations elsewhere too:
>
> 1. prstate_housekeeping_conflict() allocates full_hk_cpus with
>   alloc_cpumask_var() and returns PERR_HKEEPING on failure, which may
>   invalidate a valid partition. Sashiko reported it on my series.
>   All its callers hold cpuset_mutex, and it does not call any other
>   user of cpuset_scratch_mask, so it could use cpuset_scratch_mask
>   instead. The mask would need a more general name, as it is
>   described as being for task attachment and sched domain generation
>   only.
>
> 2. update_cpumask(), update_exclusive_cpumask() and the hotplug path
>   also allocate tmpmasks under cpuset_mutex. They could share the
>   masks preallocated here, so that none of them fails on memory
>   allocation. The hotplug path drops cpuset_mutex while walking the
>   descendants, so it needs a closer look, but each use of the masks
>   there is under the mutex.
>
That makes sense to me. Should we address these in a separate series
though?

Thanks,
Greg
