Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB62606A31D
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 16:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WU8S38G5;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=oFA4sm8K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MB3mXJGPBF4jfhewkq9A032nOlLkzcihoyjcrDMYJ/E=; b=WU8S38G5HFaw/nHrPkTLzbitED
	75xOQjU/SOVD1Khvv75jM6Qxn4En9aDh7+EUkRhR/k0SpOkA38UvWM80elD9brcNpKdzGgexL2qPr
	CdrQKiVFrphnpLbWJyBUJW89j8Ex0U2dV7dW9fqalE/RITwa9L3ymr2LXLz+M5f3EG60oZJvT+MG8
	DSe4bI2cg0sPcWaQip82s/GIm9MwVbDu13ykmDhdLbgQdehZV5X13+govx2P9A9D2bP7drZQtzfId
	RERXpgAp6b7PUGaxZmPNPhlom4mog9vty7vuDDSG+is4QDwLGMSqA684UlrEWa8UinUnmAgVMbRWQ
	deCsxO2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbh2r-0000000FysR-3ijX;
	Thu, 10 Dec 2026 16:31:01 +0000
Received: from mail-westusazolkn190100000.outbound.protection.outlook.com ([2a01:111:f403:d000::] helo=BYAPR05CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbh2p-0000000FyrV-0rCL;
	Thu, 10 Dec 2026 16:31:00 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jdPDDsxgC5FM2cTDwUu/mieDGqGElUBH+tMOHRi9y5iV27vhIJJV6jo0z6+1IB5c/5XfTgRRrmhZMgZVaGPjqaqRJgtp6wHdAsg4rZph09IVs5YGWwSKFrYrUL6jWYzhm3RAwM1o9k51qfNGGpzg/KNwwbtFf1XYKvzRz8XLFFRyXUUyIps6JfFc0G9wYakar3LdQZsrDBJWDXmxDg1TanIpH58FtHskv87yhJLXIGFgpM79ZrgCRY6YW8IYa3JsLtYxAps9s6iJkHrfbgAcwJXCh8y5oHiGi9GN+HB4I2LRGY+B/KCxvWRytovdtq8PdaNK9ALcUwY5+LLbmBUP8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MB3mXJGPBF4jfhewkq9A032nOlLkzcihoyjcrDMYJ/E=;
 b=GcXAZAElIGfBfNEdb2snLUc7znQ6xT+11nJniZex1GugkTZKP44dH3BYud4Ob/W+BN6Cf7W3BAY8fpqy6vePGmWfKWMAib3pE9WKLLTPLQFzw8k7YF2Vovw3LqITtddhHhjVO/M3pAn0QEHKQywO9hRvY1WwtiVA5449U1zT39nZWVmdvCrL5/AWxREhQNuMQOo8IFfgNzw8mfcvtgclqg5akBXVknwI0bUOaCKJcJwwjKeYPoEXXP/wHqcsgXHAR2Zj0vVF/tORxMdzJ4IstMPmbdeF+jB/gJsKFPSNejYIRPtrViHBsa83XQDhoIJylqnZtQr7PD7JFAh3pIuAYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MB3mXJGPBF4jfhewkq9A032nOlLkzcihoyjcrDMYJ/E=;
 b=oFA4sm8KfNnFf0EmpwDKLdYnNHw5Nxgcun4RNvM2LL552cA/KPflYBIsZFOeG6jMFH9iW0ryEWzQz/byOTHLbsvhwSNQ5MBBaicgEhtIzgdWyMJdd+fJ/uU619BgMW4wDZARjwN6STcqkTziWmIFleIVhg7HZU3rMAvsrRxwzFJK3pCJ2ASx8xPqkDOeiNfQDlYA6RDcwz56n6hlLDGcm9TYslTs/Q5MUcJ2upg5ZIWCE9aHZL2dzVp5l61NX62xF8IxGdHSTAeoUqMI5iW6l9gsG4d/7ShdfzUrvJRB6Yoo/trxWgUu8JdbSB5sZMi+o4+VMjRi7ZWIr3Rme/SoCg==
Received: from DM5PR20MB2134.namprd20.prod.outlook.com (2603:10b6:4:b1::39) by
 PH7PR20MB5089.namprd20.prod.outlook.com (2603:10b6:510:1a7::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 16:30:50 +0000
Received: from DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f]) by DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 16:30:50 +0000
From: lite luna <NicoleBarnes6102@outlook.com>
To: "pjw@kernel.org" <pjw@kernel.org>, "palmer@dabbelt.com"
	<palmer@dabbelt.com>, "aou@eecs.berkeley.edu" <aou@eecs.berkeley.edu>,
	"alex@ghiti.fr" <alex@ghiti.fr>, "linux-riscv@lists.infradead.org"
	<linux-riscv@lists.infradead.org>
CC: "akpm@linux-foundation.org" <akpm@linux-foundation.org>,
	"baoquan.he@linux.dev" <baoquan.he@linux.dev>, "rppt@kernel.org"
	<rppt@kernel.org>, "pasha.tatashin@soleen.com" <pasha.tatashin@soleen.com>,
	"pratyush@kernel.org" <pratyush@kernel.org>, "kexec@lists.infradead.org"
	<kexec@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 2/2] riscv: kexec_file: use 16-bit accesses for RVC
 relocations
Thread-Topic: [PATCH 2/2] riscv: kexec_file: use 16-bit accesses for RVC
 relocations
Thread-Index: AQHdiMPRNMt8D9PyeEGq42FFVDCV/A==
Date: Thu, 10 Dec 2026 16:30:50 +0000
Message-ID: <DM5PR20MB21341D41C09926D7E2CBF70CD2542@DM5PR20MB2134.namprd20.prod.outlook.com>
References: <DM5PR20MB2134A2A82E6EA1D89EC1C0EFD2542@DM5PR20MB2134.namprd20.prod.outlook.com>
In-Reply-To: <DM5PR20MB2134A2A82E6EA1D89EC1C0EFD2542@DM5PR20MB2134.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR20MB2134:EE_|PH7PR20MB5089:EE_
x-ms-office365-filtering-correlation-id: ab2b61f2-47aa-4f26-b7d8-08df56daf3fa
x-ms-exchange-slblob-mailprops: jt3MPKJsIx9sQz0pu3WskAq89eF2IlSZAdFMgb2B3tWyVQNndLTgJjzJ4Qs+iDd3LXj8MANW+HGJ7coS5oV/nmudt6KTEjXeeqB8VGSp+7HZ6n1Wz8CesqmI93evpPv9+4mtBgJ23VWfw9ALOrpgaD0Wenpr6CpZKmUGw4Vr+nYrV7ctLl+n9/GGP1SvkCqEl8u2M4vSfjTW+l2vF7eT8JPU5tdu3W3utVmjC1lUZqA4RiON19Z1wSN0aFy9T23XUZyow8sLmB7Lkbaf6EnCZwBmDBQfUS9KmseaF9oWByMkQt7bEPVLXH/nruZ4rtCHYPezDd6vv7xRvQ+e9tRbNgdV4TmLt2/fa4a7FxgEdtndoS5CgL6WZHUJuc5lFAoaOb1sD/0wF1mecm26g5lBa2qMDJFAsk+pMrRtcW8qQFr28cyvgaEV0hvH/dwq0wz5VF/Riyg8kZr892ZKQLFk+k89YpBvwGdXrDtjcqy2LBNbKZtQLz4PmOjjWtW2Su8GFHJ1IDjSZUZgd1/Xf6MNiRPKlMhhJ4VMV70/kPDmLBsxDUGHyTC+5eHaF5ib0Uk+uC4KOBu/J+u3g4fjW/awhcy+RebuIz7vLUJjqCbZ34yxFU1E1ePnK7j3FhKGGWQa0PT9bkHm7kOfnrkUwoozOehv/Gh3qlLVZlcBe1W8gb3Q9hGotiwnVCIJr/oE3zgIHSySM+cD9tdJriCsAILQ+/IGtWqZ8ZsX53JKVskppDoior143VjGcG7SGXqDp7OH
x-microsoft-antispam: BCL:0;ARA:14566002|19101099003|6140399003|31061999003|8062599012|51005399006|19110799012|8060799015|22091999003|15030799006|24121999003|15080799012|40105399003|26121999007|260806224601699006|3430499035|102099032|3412199025|440099028;
x-microsoft-antispam-message-info: =?gb2312?B?b0t6ZERrZjlwUnZ5NzlqVkZuZHVWRWtXL3VvQklsa0lRajdSQzAydjlSS08x?=
 =?gb2312?B?NnROQWw1RlBGWng3bk52ZWZZamxxeUkySWpxOHZybis0K1dJZm85eGsxc3Nw?=
 =?gb2312?B?SHVVUm5ISlE0bHEyUU93akM5dzlOeWVOV1JycjFzQ1J0eWpuRFhyOXkxNUlE?=
 =?gb2312?B?UElEVWcxRFBhOVlkT29FSnFhN3lRK3ByYTFrNXlvbXp3eXFoKytSV0lUMzNB?=
 =?gb2312?B?TktXVUlqT2FNWnBBZDNlSE5PUnB5dGFyNnZOcVVhMXhHd0g5ZHRyb0R6NUZF?=
 =?gb2312?B?YTcvVE11VS9lQ3hxRkxjQXpralUyREVuRCtMVTRteEdYMk40NHRPUk5iRVdX?=
 =?gb2312?B?ZU9zOFZtQjBZNUpjZmE5RE1Gd2F4ZWV3WnVRb3NnbFFuUGF1MDZaRnhVUWxR?=
 =?gb2312?B?WDlwUmhNakpJRmdKZjJOWXRsSFB4S1kxQUFIYitscnJhVHo0SUI4em9lZk9x?=
 =?gb2312?B?OTNDWFFOTGxaQ1R0Kzh1MVk2dHkrTCt6Z1RaOWxFRE4rOFl1a2JPN2VDVHFC?=
 =?gb2312?B?UFFISldGRWFxZGg1ekFOUVlmMkZBMnJhVk9LVjd2SFpMV2NQd0VlckdtaGFY?=
 =?gb2312?B?RXJhQVV2dzhnNHpxVTJvL0NVNHovU3F5dGU3WXQrQjB4VldKN0RsU1JGZGlS?=
 =?gb2312?B?M2Jzck0xQ2ZLZ01kNUlkVmMreUx3dlVzUkFIL3JHeXJFZ2JMcCtpejdlelJm?=
 =?gb2312?B?NnptdUM4Qmw0ZXk3ZGVFWlMva0hGR21McHlTb2VvZU5ZLzQrSEdKeHFWWkRL?=
 =?gb2312?B?Q2k4SER1MXprNUhudm91MTJvZFhoZURtZktzenpvWm9LdWZWcE5WaWlLbE1h?=
 =?gb2312?B?WjFCblczTDVOcGh3MzVHc3lPMkZxMmhubFJCbXhsMmR4U0hzYm1GdlV6K3Qv?=
 =?gb2312?B?RFFnN01ONGU0U3NLb1Z4T0dWTFpsZ3Nxd1J4VmErSktvdStERVBaV004UTdo?=
 =?gb2312?B?bnhOUU1NRitNUnR3MUllOGw1Y1BCaGxyaVI1T2M0Uk5DNzUreXlDdXV0bVF6?=
 =?gb2312?B?UEVjNndqZ1prakNaRmcrbU9TZ01hRHl3QkpYb0tCamN4ZTN2cVdQV2dGS1RW?=
 =?gb2312?B?S1QvL1BCKzJaam12cmcyeUVjeXkvZ29oRlQ2MlBnK0pmZUxlSU0wVEZ0bU5N?=
 =?gb2312?B?T0dUbFVtbk5jelAvcnpzQVYvaWFqOTd1am82UmsvN0ZTamIxc0NjcXFEWGV4?=
 =?gb2312?B?OXRjUVRFbCtoVm8yN1BqT3hySjVaN3V2aWwwMVFMRHpScy9hU01UbzNYaXZW?=
 =?gb2312?B?dzlUcUwyL0p1RUNXY1RyLzRTbVBPaWlkaUJUM1NRdWRJTGxSK2dESndWeTZS?=
 =?gb2312?B?Vk55bTh4OEpvNjZXRmthdFBmWjR1UWZPMGVZK0ZYb2JJdDNldUt3WDJWZUxZ?=
 =?gb2312?B?cjQxNjhEcjJZUjhQR1Bmdm5kZkIvWks1SXZCM1ZaMVJrT0hML2VMUk84QlYx?=
 =?gb2312?B?bUI0cllvRHBkZlo0ellOMmN5eHNLejhhK2IxaitXZDhibVJtRTVlUUwySEE1?=
 =?gb2312?Q?tssH9w=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?gb2312?B?MXllVFYxc3ZtaTRmbDMvYi8zNGptZG5JeHhjWnJ6UUdTRlhLU1dxaFZ4N3Rv?=
 =?gb2312?B?cCtZVUFTZ2R5NGQrTGFCUHYvMVlwNzdiUk5LMUUyQTN6VVBxVGxSbW90RjBR?=
 =?gb2312?B?clN5SUMzNlNlTEtHOFRmMkdPWW1OQmJhZVByS1RBRWc3Yks1bGI0WmZOSGls?=
 =?gb2312?B?VlE3VVFBdDFVK0pKQXQ1TlVkdFNyRkV4OWQvbjBLYVNVNnpkdG5PSGhiUmFX?=
 =?gb2312?B?VTVxZDlIeGpRMDJuaE0vRUhNUXpZTTNBZE94b0l0Z3g2SVdDU21Hd1RHUEZx?=
 =?gb2312?B?YzFqaVVyU3N1OHAxbTlUS2E3U1FzemJkb2xqc3ZZS1d4NWFwVy9PQ25KdlZx?=
 =?gb2312?B?U1RaSE5HRFVzRE9kbnJiRkw5V3ZLU0Q0YUFIZTZNY05wZ3JZeDZjRUVyQnd5?=
 =?gb2312?B?RDkzeGFFdlhOQTROdWJ5c3V4NkF3a3BGNnM5YytOV20zeHpYaXQ2WEs0Mmc5?=
 =?gb2312?B?ME56bTRWaHZra29KVFZNWm54Z1lxQmlBQkc0Y2pxWmIvRktlcy9ENjc5NG1t?=
 =?gb2312?B?emRIcUtzUExSVVFpOTFtVUVaWUJjbE9iYis5S3pQbis1RzBKeHBnYmdYUDdK?=
 =?gb2312?B?SVFHWk1qbmZ4eFpMcFd6bTduaVMxcWFELzgzYk5sdGhFSThzZFVCckYwb0tv?=
 =?gb2312?B?VG5xSlNQQkd5c0gxck1yU3c3ejVFN1laK21wSm5lRzRNZFVxL0xqalRBSmwz?=
 =?gb2312?B?ZHptellGK0dyRWRNUFBqZWI3YTU5cDk2YmpWczFMZGpkVlNubzNISU9seG50?=
 =?gb2312?B?cjIvWmhKUnIzMHI4OUhSRFFBZWVHNk5MOE5YRkRtOWFOd1pqU1dWRmNRQmxz?=
 =?gb2312?B?T1UyQmFXbHJtaVlXdGxJUVdGR00zTGIxYzc0SXBmRzBhRzNaUDhrTjZsVzhn?=
 =?gb2312?B?bVZhK3VYL1crMEJHaytwUXFqQXBvUnl0TGlCbXJta2s1WS9nU1k2TzE2T21L?=
 =?gb2312?B?MVkxMXlmVTdFK0FWQWc2emxuVit2Mkd6ZGpDQTZUK3dJSWJCMTZQMFhIV2tw?=
 =?gb2312?B?eE1BSW1TeFFNelVKOWJaOU82dEFPUzQ4S3ZpNW5UWVI4YzN6WkZBMEE0WnM5?=
 =?gb2312?B?NEllZ3JKWVBxK2hMMzk4MGhXM21kZTBHbjFGTXRhdHFIcENLdEs3Z1crQWpq?=
 =?gb2312?B?ZnFwSldPMTQyZWNLTlAwc1VnUmFVWFo3VkJ1YW82ajNyMTNYNEJhakhsMHdq?=
 =?gb2312?B?VTRoTWtWb01SclduWlQ4WDhhVzNKMkZpWmpVamNqRzFCZitYRUgrZUR4d1Jz?=
 =?gb2312?B?ZW9yWnB1OUVRemtpMDhjcVRGclZYU21nVlB1RW4vTTYyS2RDVzhHNlVoN3c1?=
 =?gb2312?B?N0g3OXdjTUdIQStTc3g2bVMxVnlaOWN0UjFMR290U29WZXJGRWo5bEtqU2JZ?=
 =?gb2312?B?SURzRTdwZCt5SDNpZGNJS2NvZFA3WHpHdVo3eVR6bnh0d3VKaURyMCtPdm00?=
 =?gb2312?B?aEV3d3FQbUFFeUd2OTZoVVJCQVJGZkhGRGZsNktkOGV3WEYxZXp2N29oWGpk?=
 =?gb2312?B?RFIxclE1QUlibjBHOCtHSDMzamRldlI3bGlmUCt3UUtMU0x3M3NIenZoYmFl?=
 =?gb2312?B?VmJSb3lZZVVaN0RWdjY1ZnpEaEorc0ticlJ0ZHBOd3hWMnppNGhuUHJIWGdm?=
 =?gb2312?B?MzdkWC9aZEd5RTFvMXkyS3JNVE8yUk0wQ1ZkYk5ESG9zcGVMR2xpaTN0emd5?=
 =?gb2312?B?Y3FNNWhyZXN1T29VMXRJanBybGUvWVk2V2pLclBiaU51czdESTMrcGx5cm1m?=
 =?gb2312?B?ZWFvMVd0b2p4UUtWVVgvelptQWNkMXFTUm9mc1FGQXQ2V0hMQWFMODNsSTlF?=
 =?gb2312?B?QnpQeXVFZ1k1ZlRUY3VzZC9KQXpHUi9iK1NiRUh2ZE8ySURhdWpYQjN3QkpM?=
 =?gb2312?Q?E0U/rzZHAEz5P?=
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM5PR20MB2134.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: ab2b61f2-47aa-4f26-b7d8-08df56daf3fa
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 16:30:50.5556
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR20MB5089
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_083059_251003_EA8A247A 
X-CRM114-Status: UNSURE (   9.36  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ul9SSVNDVl9SVkNfQlJBTkNIIGFuZCBSX1JJU0NWX1JWQ19KVU1QIHBhdGNoIGEgMTYtYml0IGlu
c3RydWN0aW9uLApidXQgYXJjaF9rZXhlY19hcHBseV9yZWxvY2F0aW9uc19hZGQoKSByZWFkcyBh
bmQgd3JpdGVzIDMyIGJpdHMgYXQKbG9jLiAgSWYgc3VjaCBhbiBpbnN0cnVjdGlvbiBlbmRzIHB1
cmdhdG9yeV9idWYsIHRoZSBhY2Nlc3MgcnVucyAyCmJ5dGVzIHBhc3QgdGhlIGJ1ZmZlci4gIFRo
ZSBpbi10cmVlIHB1cmdhdG9yeSBkb2VzIG5vdCBwbGFjZSBvbmUgdGhlcmUuCgpVc2UgMTYtYml0
IGFjY2Vzc2VzLCBhcyBSX1JJU0NWX0FERDE2IGFuZCBSX1JJU0NWX1NVQjE2IGFscmVhZHkgZG8u
CgpWZXJpZmllZCBpbiBRRU1VIHZpcnQgd2l0aCBLQVNBTiwga2V4ZWNfZmlsZV9sb2FkKCksIGFu
ZCBhIHRlbXBvcmFyeQpLVW5pdCB0ZXN0IG9uIDItYnl0ZSBhbmQgNC1ieXRlIHN5bnRoZXRpYyBi
dWZmZXJzIHdpdGggYWRqYWNlbnQgY2FuYXJ5CmJ5dGVzLgoKQXNzaXN0ZWQgYnkgQW50aWdyYXZp
dHkgYW5kIEdlbWluaSBmb3IgYW5hbHlzaXMsIHBhdGNoIGRyYWZ0aW5nLCBhbmQKUUVNVSBLQVNB
TiB0ZXN0aW5nLgoKU2lnbmVkLW9mZi1ieTogbHVuYSBsaXRlIDxuaWNvbGViYXJuZXM2MTAyQG91
dGxvb2suY29tPgotLS0KIGFyY2gvcmlzY3Yva2VybmVsL21hY2hpbmVfa2V4ZWNfZmlsZS5jIHwg
NCArKy0tCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoK
ZGlmZiAtLWdpdCBhL2FyY2gvcmlzY3Yva2VybmVsL21hY2hpbmVfa2V4ZWNfZmlsZS5jIGIvYXJj
aC9yaXNjdi9rZXJuZWwvbWFjaGluZV9rZXhlY19maWxlLmMKaW5kZXggZWRlMTljZDcxYy4uMDJi
ZWIyMWVhZSAxMDA2NDQKLS0tIGEvYXJjaC9yaXNjdi9rZXJuZWwvbWFjaGluZV9rZXhlY19maWxl
LmMKKysrIGIvYXJjaC9yaXNjdi9rZXJuZWwvbWFjaGluZV9rZXhlY19maWxlLmMKQEAgLTIwMywx
MSArMjAzLDExIEBAIGludCBhcmNoX2tleGVjX2FwcGx5X3JlbG9jYXRpb25zX2FkZChzdHJ1Y3Qg
cHVyZ2F0b3J5X2luZm8gKnBpLAogCQkJCSBFTkNPREVfVUpUWVBFX0lNTSh2YWwgLSBhZGRyKTsK
IAkJCWJyZWFrOwogCQljYXNlIFJfUklTQ1ZfUlZDX0JSQU5DSDoKLQkJCSoodTMyICopbG9jID0g
Q0xFQU5fSU1NKENCVFlQRSwgKih1MzIgKilsb2MpIHwKKwkJCSoodTE2ICopbG9jID0gQ0xFQU5f
SU1NKENCVFlQRSwgKih1MTYgKilsb2MpIHwKIAkJCQkgRU5DT0RFX0NCVFlQRV9JTU0odmFsIC0g
YWRkcik7CiAJCQlicmVhazsKIAkJY2FzZSBSX1JJU0NWX1JWQ19KVU1QOgotCQkJKih1MzIgKils
b2MgPSBDTEVBTl9JTU0oQ0pUWVBFLCAqKHUzMiAqKWxvYykgfAorCQkJKih1MTYgKilsb2MgPSBD
TEVBTl9JTU0oQ0pUWVBFLCAqKHUxNiAqKWxvYykgfAogCQkJCSBFTkNPREVfQ0pUWVBFX0lNTSh2
YWwgLSBhZGRyKTsKIAkJCWJyZWFrOwogCQljYXNlIFJfUklTQ1ZfQUREMTY6Cg==

