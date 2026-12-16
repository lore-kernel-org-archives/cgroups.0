Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.121
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797459638;
	b=cLClc3JF/dsX1nCysbVUDVRn80SIEOtHFtLS9rTpwtXDXxFlIK2mXpH7ME39DcbnzjIi
	 TmmN7l1pb5T0sqw90UExbtu865nK/wPdI9rCld9idHwNS/sXvzZWjvIbwhZs91cRzL8AF
	 drzjV6uR+sWBdws1+SLHtSi3ttnUzT8FVUupI2dOQGKZm2sOfMVfRY27KOZZBIDet9j3d
	 bkx9/o0iBf9DyfoT/4op2TB5rrmigRZgS2mEWx7n58+Rr/i/s2ZJQ17UNJMUvakkHGKyx
	 /EslbCz/LVHlYzlDJ8zTIi82Jkk7kYsmZtwjxNiJJns5CloCrZ21Fk6eGGsc+saP+yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459638;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=02xVD0TpoPna6vvoA3TEyC8jC6IehSpa1NNpm2UNxPg=;
	b=Tgod79IDgf5kYWe7N0zZ/2+EX5+PUyFZjfVkHIrmLJ5HxRp3RIC4GukYwd9kRNOGH5oI
	 5mECpDEwm64F7/RngagimVcL/IN8Jjrqg2Cgu8pPKzFtGfx/0l2K2XBleqpuyJg4//vAJ
	 tml+XnV76P6nxW/5qO8PPGHVQzs9wHuhlDwYkoSrzwh9h2VAPRfoi1oVM695X/DMQlECx
	 kgo6tpHuFQ/QLdgNUH6SC0IWm8ARv7Z9UemfIf/S06ZSJWhv+m5T2jcJ2qLs6WE3X4HrK
	 N5ts5rTE75bI+s4nVOykUsREM7mXyi0o0v6QYcwEF8vACW6qClb8PNJ7lJR/R7kmrBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=aEYarZWm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.121
Received: from YT3PR01CU008.outbound.protection.outlook.com (mail-canadacentralazon11020121.outbound.protection.outlook.com [52.101.189.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60664606A339;
	Wed, 16 Dec 2026 22:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60664606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=aEYarZWm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FA6GSNaOuTgLPnGzQhkiobZabMcd+6Hz9Z9siBM9OGezrXyyxiSsQG4avaHArSnCyGFMIH+fqvlhIJBbaQKrfNxbmaAncvuhzUGcaSWrbRVEACKcPzftq5GT3pPOfC0TJYcBJQEDMyqohNWhG3Edlg1zcPVO9l0xzOV0oCvqPLCpZpjVis/aAUuHBcYuCw15Mb/8V18W5RBRU9Vo8CTmKbcMSmaUkaKSsi69wVw9bMtvKsKGb+EvicAQkyei1tNdvL0E9IgHHP8V6MDvjSfP4izcpTXfelTsr547X6aPBwFJNksCJki4wialZC9ayT81/3ridBUK7EjT+6dzQt4W7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=02xVD0TpoPna6vvoA3TEyC8jC6IehSpa1NNpm2UNxPg=;
 b=oGqJB35fBZZFKZukGXwhi1aEAbvSyhJcBvyC+nKCfTdR95xIUtj1+gG8F+Fjl5tddZk2jhS9yKC8EK4PnXnfdhOdMTfMmj8grOJesmxjp5fQUL73zaQ6CabinmkFaJgDkFXdu2sb3/f6zR7mRPdw609spkl7zU/QxrnmY5jyM+h8chtyCyTAwwEFN9U5xLtrfpr9m96mqm75J7pthpX/3K8zm9HiiPbc/DAN2s+WPVRTsS/BhqQIBxtmcUFJO22z1XYNKN4XjTDiawVwg9ukJQ1Piwu838u4RCy8UZKpQlIWoCkDFlm9Jt1B1kCPVLssQch1ElJ2uohc8Ea5xc+ggQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=02xVD0TpoPna6vvoA3TEyC8jC6IehSpa1NNpm2UNxPg=;
 b=aEYarZWm9bhudjNePYSEqXnlxYX+4OJ/YW3rOs23+FIl0DZPk6nb77qcNq9C1UJ+Bkx8yZr9jSqkTaq67o8EVU+lb/cyMxNJoTvn+dUnOcMdW5vNP7taOR6t4st8XHdqCHrMBUxROKk+fLLX0Q9BJ+7k0KlM0C42MJsf+DzyNAdS/cA5Pra7que9eFKeRYKwM3bWeUfx3tmhWAzizTW9vpnZE3YKuSz7yqWC1sSheMFqBDoWyceD0CP3ZE+bYVb0HEAJ52KNpKdCO5vsVtYRrETn6Mnnl1nOyAm6vi1hYTC8kg6PcPLkxfF0lp//2OUOvRYA2WtbtKr9J69Pa91Q+g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT3PR01MB205979.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1c7::14) by YQBPR0101MB6304.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:39::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 22:20:29 +0000
Received: from YT3PR01MB205979.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::c44:538a:b098:c192]) by YT3PR01MB205979.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::c44:538a:b098:c192%5]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 22:20:29 +0000
Message-ID: <fd14cc3f-67ec-4714-a9b1-034b28a6daf9@efficios.com>
Date: Wed, 16 Dec 2026 17:20:27 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 01/58] rtmutex: Pass a deadline donor change down the
 chain
To: Juri Lelli <juri.lelli@redhat.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
 tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
 will@kernel.org, boqun@kernel.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, luca.abeni@santannapisa.it,
 tommaso.cucinotta@gmail.com, mathieu.poirier@linaro.org, longman@redhat.com,
 ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 shuah@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org,
 parri.andrea@gmail.com, m.szyprowski@samsung.com, kayracizmeci@gmail.com,
 weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
 cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <fa8684fcfdd77cf35bdf3feb86ac5687a76535e3.1797258820.git.mathieu.desnoyers@efficios.com>
 <ayFAVM6krV5w6oDw@jlelli-thinkpadt14gen4.remote.csb>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <ayFAVM6krV5w6oDw@jlelli-thinkpadt14gen4.remote.csb>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQBPR0101CA0096.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:4::29) To YT3PR01MB205979.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1c7::14)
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
X-MS-TrafficTypeDiagnostic: YT3PR01MB205979:EE_|YQBPR0101MB6304:EE_
X-MS-Office365-Filtering-Correlation-Id: 1eb9ed16-ba09-4ed6-0df2-08df5bc2ca98
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|7416014|5023799004|56012099006|4143699003|3023799007|22082099003|18002099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|261021135927099003|261026121527099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	0RkJbxaD+9pUgorzx8IDRmP0lyuW8ipBdmd8vFKPw8t/yX2+QMOFkqlQFsCFMruBmYWheQIYgmZDJ7ixtDpOhYHqWgeMruNLg8JBLRbDz6Qh3AuQZ93lwdxyBK/wH4jBgN/g7Y9ISq/VeaJtK/f9ExKEAd0vTJFjYb41PmVtpEyBI/y42D1/PTnrqOsUppUkwpT4TKahKwpuz4k84Ib5E84bEEiVYZmNmpYZD3wvNpXROQiaCRs6/3qVt2D4JHCq21hxz4jtHifntpyIslMguwqqR7YBt8FdxWl91LSIS5zU1+YWH1AuJz1kz8NcE/llSd7zcJYL1xDMqcbqMtYdFqNx0/LCvV4+LN5j+fDOn7UnWurRZoGAo23rOwe+WGRpmoAnP3/FXqPabL0JLpsHvQqhUG5WJCNy8OGfhfE17F24vsnF8bKuwJm4WAMqHUqu8CM3o3RaFV7rmBhQxUF92AcPZjItit1bAllKOSuQ8u6owuHCzTAdd0TLtBpHn1WuoiSI7znIgqjZ7BihAvn0vF6kfgehFVR78R38HROLdZng5d/UiKrCmnv1SeKPaDLCMG2vAA3D4zRt4cRCkt6NPngbUje53pzbO22/upl5zvg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT3PR01MB205979.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(7416014)(5023799004)(56012099006)(4143699003)(3023799007)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021135927099003)(261026121527099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S1RQa3BJQkU2N3BCU0pXMkZmMUtkTFBqbWVBOWt4QkNKaFJQeUhnQ2lmWDhB?=
 =?utf-8?B?NS9saWV4cUoxQ1dRRlZpUmM1VjVnalptNGhUNUpETE5sbW5wQ2h6bE1wTjJz?=
 =?utf-8?B?cmVCVjNLVEFjS3hZVkVGSU5kb1VpTnVlKy96VTVEYzlCMTd3OG5PdmlnaTBJ?=
 =?utf-8?B?MDdMK1IzQzRmN3Z4QmFVQXhxZllaK1pBdE43dnF0aC84STEwekdJc05TUUg0?=
 =?utf-8?B?cm1jTTkwVGtsOFhpdFB3c29qVHNHZDFGaXEvS1lHaGlSQ2dhc0dCeWdWUEFJ?=
 =?utf-8?B?SHN3K01tM0NTSldhdHdEVzErN0NaL29UdlFncGJhbElpOXNEZ3lFT05ibzNl?=
 =?utf-8?B?OGY0engzZjhpWFQ4QWY2SXc1UUl1VFBCUjllMTFuVGtvZlptelQ0RHFzMk50?=
 =?utf-8?B?ZWFvYWpXdDdoUXp3ZENWUWJIZTFQSmk3YVlKbXFqamFHVmhSRUFVOFFETVFJ?=
 =?utf-8?B?aG5LZWRJRDhrRk9iWEh5Nytna0VDYkJ1Z0RsRUJRM21hMS9WK3dzZ1RVZk05?=
 =?utf-8?B?YUhja29XaVQySytTZDd3bFlrZENEWDkxQlVjWGJsNFUzdkNzcU14Ui84VG5p?=
 =?utf-8?B?cHpFTXVaTGVUQmZ4MWp3Y3VBem9VSjd0VXB1VVZVZ3ZqTjUrenJOdzF1MXdi?=
 =?utf-8?B?NGU1TzJLVWxwRU03OTJXOWh2TXFXam1NdDQxbDl2QnlSK0t4dE9DQ3dqVXU0?=
 =?utf-8?B?V2djRDVlK2YrS3c2UDk3YXNtL1NTN3lENC9SQXdKcmpCUG95WG8rSVJEY0RH?=
 =?utf-8?B?YjhwU1g2S2s1ejVqRjN6cXlUTWdrMUl3UDZFY3VQMFR6aXhPOEJjK1FDZ3Ra?=
 =?utf-8?B?UlY2b3gweWV4QThZZENYYXF2WlU5Znc1UWF3Rk55d1RiMi8vcjMzUHczdnVw?=
 =?utf-8?B?enYwdUVEeWdNeS92bElueXJvZjkxUkt6WGhKcllwbnU4YzZLWC9Pb2ZOWUxL?=
 =?utf-8?B?WDdWRFNPSWtzb2lXdFFDQWJ6NVhZS29mN3h4dFdzRWIvbXNVK1Uzd0dua0pO?=
 =?utf-8?B?Mm5UMG5kUUhmMWw4Vy9wdUE2Snkya3BGVlBxdDRnYWFVV3JWYXVtUUpnVGF5?=
 =?utf-8?B?NGUyZUFzWk55SEwrSXc1d0pYM2ppZDNPV1BEU2g0aTZiTHd4ak42UTZYOFM1?=
 =?utf-8?B?L09ralk3dHdhenJEeUdheis5VnMxU09RUzJ5YWpYdDNZdkZaT2EwSXlFUkE2?=
 =?utf-8?B?dzg4eGZ3NkV4M0VOTnBqVDc1SVN0dFJnUWhPOVBJTlgrVXBrbHJNOTFqVzM4?=
 =?utf-8?B?STVRMDNOTkpiME5jSXBHTTRTWklDak5NVzZra0E2aU9tc0g1NFU1UDdpaGN1?=
 =?utf-8?B?OGltc09CN20wYXU3NjNOZzdmVDRxYkk4L29iZVh2ZlZxV29tWldJWVFJYkhn?=
 =?utf-8?B?QTlMbnNmeTY1K2Q3bTFPOWhyaU5MdWQ5YmJWNUxNblRReHBqQ1FpMDMzV1hJ?=
 =?utf-8?B?em9yMGRWcmRmNnV4TXR0b0Urb0dLZlNjWEFyMC81Zzd0ZlRSNWwvaGMvSFln?=
 =?utf-8?B?M0ZVczJETWNPQzBuR1pjUUZKWHJndzRNU3NSRTdETnVKdXBFcDZlL2pBVTA2?=
 =?utf-8?B?d0lXaENhVDBZb2RzWlR0bDFkdTllU3laVGxWV1RLb2o3dEZUa1BKamFYcjJS?=
 =?utf-8?B?VjBDbDRYYXZzOVd3WGFGTURlL1FaRVI0cmpjWENCM2N0MHJ2SEJjVkJZNHN2?=
 =?utf-8?B?RWxJcWNYNWlFRXZleHhETUFKZXZaY29LQzlXaHczcVVzN2NsUmVuOG1HQ3B5?=
 =?utf-8?B?VTBMck1QUVNnTW1pcE95ZkZlRnk2WHA4MTNyK3VaYTBJNjhUVXZLR0trekln?=
 =?utf-8?B?NFY5ZHdNTlJjZlZVT0ZNOCtnWmYycEQwUk02dy9jSWE1cmE3YkMweEh5WWF6?=
 =?utf-8?B?VjZZWm1vQUNzQUlkby9sRURiWnkyTjhPMWJPSFNQaVQrckxsN2dzeW41Ymk0?=
 =?utf-8?B?OVBWeTBpNjhZWmwwbTNzVTZ4SG5VMTRsSjROZWFBL2FuWFdEK2tnM0R5UDdk?=
 =?utf-8?B?eFhBeVpKS2s4aE53SFltVFBnWWFzUWpQVTl1dFhjR1Y2djNFTERjOEtTS1hC?=
 =?utf-8?B?MGMzT0lzR25UeFRuMXNORFR2SFZBdm5URmRsS1BCL2tjaXdKQXF2ZTY3NFhC?=
 =?utf-8?B?dzR2Vk1aRExrTGNkd0E0MzR3R3Y2SG12bFV0WGxmckptcys3VTVoY3pNa29y?=
 =?utf-8?B?UE0xTXI3UlNCWExaRVo4L3YveEhWY0JXRHd2ZW1KTUdmU1pkWVlPaXlYME5n?=
 =?utf-8?B?czh6b1lhazVQd1doY3JMVE1FM2ZhKzZCTGdtWW5FTUphWmNzc2ZXYm9wVkZr?=
 =?utf-8?B?WHB3aStDbjcvMUhsZjc2OG1VZ1drTG9VclFHa2JtODFJeWxrVGgyV1o3Yksw?=
 =?utf-8?Q?eyhqLYs5gsCGTuJ3A+GbagVgtwpA/kfOgX3xV?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1eb9ed16-ba09-4ed6-0df2-08df5bc2ca98
X-MS-Exchange-CrossTenant-AuthSource: YT3PR01MB205979.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 22:20:29.1532
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xyDovhXjoPqnzmCLpd9AIkK+LwyC9Yy+j3FhJSEExVOxsr0ECourC6vSCnepfI4jtxpFpV/i7VsSFYlpKh9qdbkk4qAuQEXqeLamyJhiOGs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQBPR0101MB6304

Hi Juri,

> I wonder, though, if we can get away with something simpler here. With
> proxy execution, the whole pi_se donor business should (hopefully) go
> away, so I'd rather not add new plumbing to the chain walk that we'll
> need to remove soon after. What about simply not stopping the walk
> early at a task with a deadline priority?

Agreed, your version is simpler, and it fixes both outcomes. My
reproducer gives the same results as yours, on one CPU under KASAN. The
changelog below has them. With the whole series on top of your patch,
the deadline selftests pass. They pass with and without proxy
execution, and on PREEMPT_RT.

02/58 stays, with your Reviewed-by. A walk can be preempted before it
reaches the owner, and the owner then keeps the old donor for a while.
02/58 keeps that donor readable until then.

The next version carries your patch as 01, in place of mine, with you
as its author. Can I add your Signed-off-by? Here is the changelog I
wrote for it. Please correct anything you see wrong.

rtmutex: Do not stop the chain walk early at a deadline task

A task boosted by a SCHED_DEADLINE task runs on the parameters of its
donor, dl.pi_se. Since commit 2279f540ea7d ("sched/deadline: Fix
priority inheritance with multiple scheduling classes"),
rt_mutex_setprio() copies the donor of the top waiter to the owner. A
waiter in the middle of a chain can be a SCHED_OTHER task, with no
deadline parameters of its own. So each owner along a chain points at
the deadline task at its head.

The chain walk stops at a task in two cases, because nothing below can
change then:
- the waiter of the task already has its priority and its deadline;
- the waiter which the walk follows is not the top waiter of the task.

That commit made the donor a third value, and these checks miss it.
The donor of a blocked task can change while its priority and its
deadline stay the same: nothing updates its deadline while it sleeps.
The walk then stops at that task, and the owners below keep the old
donor.

For example, O and M are SCHED_OTHER tasks, and A and B are
SCHED_DEADLINE tasks. A task points to the lock it waits on, and a lock
points to its owner:

    A --> L1 --> M --> L2 --> O
                 ^
                 |
    B --> L1b ---+

A has the earlier deadline, so M and O run on the parameters of A.
Each of two events gives M the donor B, and leaves O with the donor A:
- The wait of A on L1 times out. The walk from M stops at the first
  check.
- Another task switches A to SCHED_OTHER. The walk from A stops at M
  at the second check: A is no longer the top waiter of M.

O keeps the donor A until it releases L2. This goes wrong when A
leaves the class or exits:
- A switches to SCHED_OTHER. Its parameters are cleared at its 0-lag
  time. replenish_dl_entity() then gives O a deadline of now. The
  deadline tasks on its CPU wait behind O and miss their deadlines.
- A exits. A is freed after its 0-lag time, and O then reads its
  parameters from freed memory. "sched/deadline: Hold a reference on
  the deadline donor of a boosted task" keeps them readable. The first
  case then applies.

The locks can be PI futexes. Setting up the deadline tasks needs
CAP_SYS_NICE. The other steps need no privilege: FUTEX_LOCK_PI calls
with a timeout, and a switch of one's own task to SCHED_OTHER.

Both outcomes were reproduced in a VM with one CPU. In the timeout
runs, B waited on L1 itself. A third deadline task ran 3ms jobs every
50ms while O held L2:
- With the patch named above and without this one, it missed 1 or 2
  of every 3 deadlines. The count depends on the case.
- Without both patches, KASAN reported a use after free in
  replenish_dl_entity() in 3 of 4 runs, with O holding L2 for 8
  seconds.

Fix this by not stopping the walk early at a task with a deadline
priority. The checks cannot see a change of donor, so the walk skips
them at such a task. rt_mutex_adjust_pi() makes the first check before
it starts a walk, and now skips it the same way. sched_setscheduler()
needs this. A blocked SCHED_DEADLINE task can leave the class while a
deadline task waits on it. It then takes the donor of that waiter, and
keeps its priority and its deadline.

The cost: a walk through a deadline-boosted chain always goes to its
end. Such chains should be rare and short, and max_lock_depth still
bounds the walk. Passing the change of donor down the chain would stop
the walk earlier. But proxy execution should replace the donor later,
and that code in the chain walk would then go again. A small change
also suits stable.

With this patch, the third task met its deadlines, and KASAN reported
nothing. This holds with and without the patch named above.

Fixes: 2279f540ea7d ("sched/deadline: Fix priority inheritance with multiple scheduling classes")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
