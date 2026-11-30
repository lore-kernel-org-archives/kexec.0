Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A67606A31C
	for <kexec@archiver.kernel.org>; Mon, 30 Nov 2026 01:29:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1KhkQ1dZ;
	dkim=pass (2048-bit key, unprotected) header.d=nec.com header.i=@nec.com header.a=rsa-sha256 header.s=selector2 header.b=du+iGbEq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	In-Reply-To:References:Message-ID:Date:Subject:CC:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7tWr2wfHZ+4p9SNA5Izj3whp+SqjdExATvupLdz6exM=; b=1KhkQ1dZjhDgSC7i61DfFiQD3E
	Hk+esyujkebNbT212eth/hHrr4SndJx1huFi8NoEQN1LmVBTW4HGzGrg7A185ps88viAvkJf9QjYT
	VPld+jM2Uk1vkZf5KYct7xz+anT3xM9wheAv9uPx/lKOO3AAtQLGySSsU7atddtQjfnhLpWuEkps6
	A2z9HIlO4WfXG5eofdwIExT1jlyL7ye+8NtfQ9jNEe2B1caKnhY9hZxbqaJ5iV1B/xDzW8iyVzFjW
	9pcsbHFxyGhZ8S7kxP5PLooG+Cw7J4DNf9q8M+pfIIna+ISbT3VqVL9cTgEHd/PytAh+XcZhzRQxG
	GPzNz1qQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqD1-00000002pMz-2uFv;
	Mon, 30 Nov 2026 01:29:35 +0000
Received: from mail-japaneastazlp170110002.outbound.protection.outlook.com ([2a01:111:f403:c405::2] helo=TYVP286CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqCv-00000002pIc-1z9K
	for kexec@lists.infradead.org;
	Mon, 30 Nov 2026 01:29:31 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CLY/XLnXU4sY4SsMvblsVtYKRubbJEwTHiWVhq9URyO/4pjXiHwGsDUpUlWs2kyNh8McdDHB93zzHBoL0HwohXqSRgvCGEiRNNHz9+ctrRFZqye8U3LhyZ2P+zfH/nvObEJmZYVTho6r9ZFjWlaqAi6S7rG6fUJ6Zk4QXr1y4yxrWgeJfpkIwJ7Vr+sdPOou6n3KweK752Czalb0TMWigVfAv9PP/xxg69flrFm82mTGwsXZZQH0zOXOvsdLNYY8giayQ+p2OARwk2ip7r5PLI2PaBcqXSTClZ/AnvGqWzALBPQn7XKjldhXRivgtvTTYlJLE/pMvw7QB3mwsvUApg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7tWr2wfHZ+4p9SNA5Izj3whp+SqjdExATvupLdz6exM=;
 b=Ff9PTrFUlHHjtOsop6B+j7APdSy1XwtJdzefcRj9TMKB3ZvhZ7NTRanxvqPsQvCtWwyyjlsBr6RcNeDB2SPpdOuf7Jl18Ce3ogXF+K+YAJqGdcuGhJnr9EyuA72ehQ5e25Do49vS+iNVQe0uJP9fATt4nJ+n27CTstL97RO0IbbjZcQ7fwzrowm5tvbLi/3YB7BJk5YD/ZRe5V1VnH/JBGwO5ooYPjfnZjr92r5FARxX0txCIfreJwO63VF8UpMCzPzqL3Oxb0e7TiyvNyFH4cIvwQELhuVDnilUNB0SusyHqHTRxWk1xOC/9c9MZn5eyvCZHXcQbhRFJuSQP3scew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nec.com; dmarc=pass action=none header.from=nec.com; dkim=pass
 header.d=nec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nec.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7tWr2wfHZ+4p9SNA5Izj3whp+SqjdExATvupLdz6exM=;
 b=du+iGbEqCY1qPf7gamuyrBJce7RrribOZ3QZ02NdCUDa6xVZRKyVXvNyvuMFgwfcGPCDld8vXry833u3cj0gnN/U/jlYk2LoVoBxqmOK0dn0X/Zyjnsn359bqh0O2DQ/dAu/kLGEDq26CZUQITH4jTxSqptngCEcbjI64wjKZ71jAm5IM8VtxdngR77fdIY992QRfbDWWz1T/ypse7dzHXaT/uyl3q/l7FK+1NEcTT4gyRCEIOKOlT93vGhMWyUXjPnzO1qSvYMf5nrT04IIeHCb9w5e+yfZB/sp0extuq1bF5vlKbKbClcK1CYOyDThzyXBlm2l52qwVJ+gVEk05Q==
Received: from TY1PR01MB10753.jpnprd01.prod.outlook.com
 (2603:1096:400:322::11) by TYCPR01MB8174.jpnprd01.prod.outlook.com
 (2603:1096:400:103::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 01:29:15 +0000
Received: from TY1PR01MB10753.jpnprd01.prod.outlook.com
 ([fe80::2a66:6d54:28:11]) by TY1PR01MB10753.jpnprd01.prod.outlook.com
 ([fe80::2a66:6d54:28:11%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 01:29:15 +0000
From: =?iso-2022-jp?B?SEFHSU8gS0FaVUhJVE8oGyRCR2tIeCEhMGw/ThsoQik=?=
	<kazuhito.hagio@nec.com>
To: Coiby Xu <coiby.xu@gmail.com>, "kexec@lists.infradead.org"
	<kexec@lists.infradead.org>
CC: =?iso-2022-jp?B?WUFNQVpBS0kgTUFTQU1JVFNVKBskQjszOmohIT8/OHcbKEIp?=
	<m-yamazaki2@nec.com>
Subject: RE: [PATCH makedumpfile] Fix incorrect-fsf-address error in license
 file
Thread-Topic: [PATCH makedumpfile] Fix incorrect-fsf-address error in license
 file
Thread-Index: AQHddvM7ZyDZdlqcykaAweXX0lWS67dF5d/Q
Date: Mon, 30 Nov 2026 01:29:15 +0000
Message-ID: <TY1PR01MB10753C9EB7E3ABEE6CD162D97844E2@TY1PR01MB10753.jpnprd01.prod.outlook.com>
References: <20261118002344.11968-1-coiby.xu@gmail.com>
In-Reply-To: <20261118002344.11968-1-coiby.xu@gmail.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY1PR01MB10753:EE_|TYCPR01MB8174:EE_
x-ms-office365-filtering-correlation-id: 553b6b95-e454-4b5e-9066-08df4e8158ae
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|6049299003|376014|38070700021|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|4053099003;
x-microsoft-antispam-message-info: rzrtXE21m8r0e+3pN/cA7DPZc1tJ6ccJ//8IIfdVpTFjcXDoBhQUg9a5uZG4ZeaCE1neP1sSxlVVV4x/3KBFeYQDCtu9RCl0iwWfhKXk076zwaykoBdlpRoAQViU7tnjnoqlU/f4LBphkhuea3JzSM0UFBZDE737Bh+rMZq3T51X2E5LLNExcyIalmsgY1O1C9iyKXld45zFGKZ7TlQyY148V+yfGG7n2iQEARMgXdkmk2SQ1xE4RyEgxCMw2UpcMuOUe9HvyfmIWc+obfvdBki8qOd234jYDNXn8bKiLkDCculiEyp1hJMuyqeg4VCqn1Y4bbrXMdSrQsxjgku8mI1e4AG2rg4VUL6cM+zZhkfepUMrHNh417Tryk+/Tn8EMTx4jww9WfusTb4dC34D16gCX6XVAHKkacpgylD7GqCvAtX9L15Tz5ewoth0r44sJVLCYlWsSic8iqikbUYrJpknOYzBVkaTmpKCtuNbLtGYa61SXIxSEwxpYOO4dQERlZc/lh8tfwqIsR9UQmCLkBCjVUY6rcSN3cXeJnhZHuKgRRlX9/71rWmKcsiq1/tkw+KYoSfSnJ2GkOjqnAjI9qSmazoEsVElXtTV9ZF1xNFOsVBt70fWabAoxyUinFZcEdZz9jes2QpwF1d+rG+lBM8VmFvP55g5CFfT9bRayxCQWG5c3GAJAXowwdqivGWdnYOLyV/pRy9tq/lFlxNvHOtSndvQVK/IHd65jRc+KdU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY1PR01MB10753.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(6049299003)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(4053099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?QWVqUndJc056cXdhd0RMMWdsYUtYTFY0VTVZQ2NXeWJxT0hQQ3JDTnBl?=
 =?iso-2022-jp?B?c3VkN3RUbVpJd1lQKy9PV0JZNFhSUlZvZmdwMU1sdHIwUFBpcUpVYWsr?=
 =?iso-2022-jp?B?M3RrR0o4aW9raENRU1U0RDFjVVc4c3VUc3had0NjRlpUYXA2bEZOTFZO?=
 =?iso-2022-jp?B?N2pINE5sTXBKR09HTXIzbEJGbmJYM1hCUVY4SUhrcWJRL0Z2K2IrbHRa?=
 =?iso-2022-jp?B?QW5XNU54cm1HN1dmWFkzVEVqclNIWERmdlRwa1lUVjgrNXdaYTFqMUV0?=
 =?iso-2022-jp?B?ZHkyd0NzT3ZVc2syWjQ3cElQenV6YkpSVmJiQXNZK2lsd3l6OHpZYmhD?=
 =?iso-2022-jp?B?NkVVVG9VTjFDM3EreWtEVWFCcFpZdUc4VDRmL1poUHpBdXZUT0loVkNr?=
 =?iso-2022-jp?B?Qi8vVDRTS2xkb2dyRmg1QjUwS05Wb1hpQ0VXdnl0Wkp5aUNGbGdKZzBT?=
 =?iso-2022-jp?B?L25NNlBXOGN2dkRXN285b05PUVdsa2w3VVk1OFl3T0tGUUZpM2tWR3pu?=
 =?iso-2022-jp?B?ZHJtRTRHSmxPb0tYcFZsOGlucFFzYldwaytsdDhIYjltemxlVERHdElt?=
 =?iso-2022-jp?B?Rmx3NkFQNzNpVStISVRzN1BzSXhrR1FMRk5iTEptQlRnQ2ZsbTJQMzV6?=
 =?iso-2022-jp?B?NnYzQnBoWUY3Yjd6dlRnQTRrK3FhSVJOeHhQRlRYcHI1SkY0djcwbk5a?=
 =?iso-2022-jp?B?Szc4eEFMZUtpZHZzRS9kdlZ6R21TWTBnNnpvZ3BrMDJCRjBoSURUMWRE?=
 =?iso-2022-jp?B?L3drV0xlQzNUbUUyY3UyS0d3ZVFneXJ2aHZXdFFqQ0NySFNVVUdxTmM1?=
 =?iso-2022-jp?B?ajY5dGRWZDNQQVlqZVlhbGt6YVpzT0QxbGt6L28zMEZEVGlteWdPMVl3?=
 =?iso-2022-jp?B?dmx0UUNmaVpZdi9oZE1MaTJnZzNobXRaMWlmUGI5cVVQWXpDZ3htRERE?=
 =?iso-2022-jp?B?RlRSUllKNHNINWVjdmY1TUFWT1hGb21nLzI1RG1hbzc0UkdEcVl2R1ly?=
 =?iso-2022-jp?B?VXA5M3BheXhFTDlDci9vckJ6Vm1hRi93ZERuSHF3WWRRMkJ6YitTc2ta?=
 =?iso-2022-jp?B?QmtHZXkydll2ZE0yclNiNzBIZjV5VzdqK2luaXNsaWM0TElWQXNUWnRF?=
 =?iso-2022-jp?B?SjZDV1RETWxXd28zdFUwYmd0SXc0Z0YzQ20yRVp3cXdqZzFtanRNUUFX?=
 =?iso-2022-jp?B?NGM0RHFlZWFhcTF0N2hIWi9rcEhYRGxhbkxyTU8yMUt6Z2VDWGJlZnlu?=
 =?iso-2022-jp?B?cXg3V3hFazBnMHJGa3IyUW4yY2R2OFNHTTBxdnBBMlU1SDBCVjd5WjZ3?=
 =?iso-2022-jp?B?MXNVVkc0cVQvcjExRHVkZFFmaWZGYzI2NVZ3OS9ZUnM3N21jL1ZtRVUv?=
 =?iso-2022-jp?B?Z0Iyekt4dHNHdVlWeVN3R2tIZ29XYXBTc3ZCYlJXcGV4cHJBNUl6Zkdn?=
 =?iso-2022-jp?B?UC9ZRWlXUGxJdVZTcWtOYnE0N244RGtQaWVlMW95blRML0dwTXlTVURr?=
 =?iso-2022-jp?B?NjBqODUwQjlRUDAyZ21OR0k1enlPYVUzZzNtWUR6QmZVWEZSci9jL0N4?=
 =?iso-2022-jp?B?UDJFNWJjaDZIOVBIS0pkOThwYkEvV1FQRkFmMm4wMVdGKzdERytmVGxk?=
 =?iso-2022-jp?B?V2l4bGZTRURWdEplcFRmTGpzWEF0T2VEVHZhNm0vS1FSelZVUEFWNEhp?=
 =?iso-2022-jp?B?NHdQRi9QOG9wcm1RazhOR3N5TnFTVlAzYTBiekkxbjR3TnozSGdHc3B1?=
 =?iso-2022-jp?B?WDc2Zlg0WVJOa2MxcHJmV3RBa0p5TVJoRStrYk5McTlvUDFacEVneEFL?=
 =?iso-2022-jp?B?a1prQmlJVmVsd29PL0xnYVR1M0RmbE0yMCt2T2xoSEtLNEN6UVVBQlhy?=
 =?iso-2022-jp?B?VG1iVmxnVFBaYllGU3BrNUwrSXhjL21kaDlYSk5rRG9QNTFwQldGVnpS?=
 =?iso-2022-jp?B?T05qVzFUcnVURWhNYW1rb0FpQ2FUT096VXZBVU1jOTZYcmxjUUIrMkVi?=
 =?iso-2022-jp?B?enF4ZXVYYlUrTExsOGNrSlNDTFNLOEJFVyswTjh6TG1YcVcyWittSUhx?=
 =?iso-2022-jp?B?cUFib2llaDBtNzMrd2dPTzVyejVpR1hreTRuT1dVVFhOVG1GMHUzVHE0?=
 =?iso-2022-jp?B?RlBZTS9ZdTNXNGxGSmVoRXd5MXl0Y0RneU9hYVd1SHJWa0hwUDhLTGp2?=
 =?iso-2022-jp?B?Ymx1ZE1zVTV1aXE5V2orUHFmRE0zUnZwOGdQck1UNXUxMnZRSk00OXhC?=
 =?iso-2022-jp?B?S2F0bVZCeWdnL0VabFpVdmd3Y0gxMFVEbDdZU3pvenFManhIbDVLZitt?=
 =?iso-2022-jp?B?MjREcUJRVHdJOGd2L2tsNHRYeTV3Y3d5c3N6OGxrVVBFVThzaWJOanli?=
 =?iso-2022-jp?B?c0pYd2hVVEcxenhIN0xaVmRTVjEzMHJDZmYzZkNoS1hCVEJNZ01GdTN1?=
 =?iso-2022-jp?B?RVc1bEN0TEdvdXFPY1AwOG84dndjYkxLN3RMVkRTQjJqYlRKdzJWTFpS?=
 =?iso-2022-jp?B?UkRLd3lkUCtQeCtoL2hEWUNjTXc0R1R2Wlg3QT09?=
Content-Type: multipart/signed;
	protocol="application/x-pkcs7-signature";
	micalg=SHA1;
	boundary="----=_NextPart_000_00BA_01DD80B5.A5356A00"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY1PR01MB10753.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 553b6b95-e454-4b5e-9066-08df4e8158ae
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 01:29:15.5446
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e67df547-9d0d-4f4d-9161-51c6ed1f7d11
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9HNsA9a32EXe0AmqV5n9BfsgFhwkAm+NLB8OtooLColJXVHxivrJ5SBJMivrtB/syhe7TrwMJYxfxsZiUjDsPg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB8174
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_172929_858357_DCD486A9 
X-CRM114-Status: GOOD (  13.48  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

------=_NextPart_000_00BA_01DD80B5.A5356A00
Content-Type: text/plain;
	charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit

> -----Original Message-----
> From: kexec <kexec-bounces@lists.infradead.org> On Behalf Of Coiby Xu
> Sent: Wednesday, November 18, 2026 9:24 AM
> To: kexec@lists.infradead.org
> Cc: YAMAZAKI MASAMITSU(山崎　真光) <m-yamazaki2@nec.com>
> Subject: [PATCH makedumpfile] Fix incorrect-fsf-address error in license file
> 
> rpmlint reports the following error,
>     # rpmlint -v makedumpfile-1.8.0-1.fc46.x86_64.rpm
> 
>     makedumpfile.x86_64: E: incorrect-fsf-address /usr/share/licenses/makedumpfile/COPYING
>     The Free Software Foundation address in this file seems to be outdated or
>     misspelled. Ask upstream to update the address, or if this is a license file,
>     possibly the entire file with a new copy available from the FSF.
> 
> Update COPYING to latest
> https://www.gnu.org/licenses/old-licenses/gpl-2.0.txt
> to fix this error.
> 
> Signed-off-by: Coiby Xu <coiby.xu@gmail.com>

Hi Coiby, sorry for the delay.

Acked-by: Kazuhito Hagio <kazuhito.hagio@nec.com>

Thanks,
Kazu


------=_NextPart_000_00BA_01DD80B5.A5356A00
Content-Type: application/pkcs7-signature;
	name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
	filename="smime.p7s"

MIAGCSqGSIb3DQEHAqCAMIACAQExCzAJBgUrDgMCGgUAMIAGCSqGSIb3DQEHAQAAoIIbHTCCA3Uw
ggJdoAMCAQICCwQAAAAAARVLWsOUMA0GCSqGSIb3DQEBBQUAMFcxCzAJBgNVBAYTAkJFMRkwFwYD
VQQKExBHbG9iYWxTaWduIG52LXNhMRAwDgYDVQQLEwdSb290IENBMRswGQYDVQQDExJHbG9iYWxT
aWduIFJvb3QgQ0EwHhcNOTgwOTAxMTIwMDAwWhcNMjgwMTI4MTIwMDAwWjBXMQswCQYDVQQGEwJC
RTEZMBcGA1UEChMQR2xvYmFsU2lnbiBudi1zYTEQMA4GA1UECxMHUm9vdCBDQTEbMBkGA1UEAxMS
R2xvYmFsU2lnbiBSb290IENBMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEA2g7mmY3O
o+NPin778YuDJWvqSB/xKrC5lREEvfBj0eJnZs8c3c8bSCvujYmOmq8pgGWr6cctEsurHExwB6E9
CjDNFY1P+N3UjFAVHO9Q7sQu9/zpUvKRfeBt1TUwjl5Dc/JB6dVq47KJOlY5OG8GPIhpWypNxadU
uGyJzJv5PMrl/Yn1EjySeJbW3HRuk0Rh0Y3HRrJ1DoboGYrVbWzVeBaVounICjjr8iQTT3NUkxOF
Ohu8HjS1iwWMuXeLsdsfIJGrCVNukM57N3S5cEeRIlFjFnmusa5BJgjIGSvRRqpI1mQq14M0/ywq
wWwZQ0oHhefTfPYhaO/q8lKff5OQzwIDAQABo0IwQDAOBgNVHQ8BAf8EBAMCAQYwDwYDVR0TAQH/
BAUwAwEB/zAdBgNVHQ4EFgQUYHtmGkUNl8qJUC99BM00qP/8/UswDQYJKoZIhvcNAQEFBQADggEB
ANZz53xPdtCNv+y6or40xSgytXz8bJwsK70JnlO/a16qEUi25Qijs8o9YU3TRgmzPsOg42NVG/K6
76054UO5OKPmL4omO++gUFb5xgr9OM3EC3BRlJeYBN/DX5TVFckUQZzEXXVkFQ3/VTDsho//De8s
uWNG9qr837xp/S4SSGSa4JXwpu8pjwGxFbUMHaX+aSxpJHges6cccWLuysiXrBddisL4R4ZuKsRW
MZXQZ4mFK/lspl1GnQyqguSZUd1wt9tWPWHkauFc1vb+Pd5BzAeuY1K/U1P0K+nH/bb3gl+F0kEY
24GzBBzFH6SAbxUgyd4MiAod1mZV4vxIySkmaeAwggROMIIDNqADAgECAg0B7l8Wnf+XNStkZdZq
MA0GCSqGSIb3DQEBCwUAMFcxCzAJBgNVBAYTAkJFMRkwFwYDVQQKExBHbG9iYWxTaWduIG52LXNh
MRAwDgYDVQQLEwdSb290IENBMRswGQYDVQQDExJHbG9iYWxTaWduIFJvb3QgQ0EwHhcNMTgwOTE5
MDAwMDAwWhcNMjgwMTI4MTIwMDAwWjBMMSAwHgYDVQQLExdHbG9iYWxTaWduIFJvb3QgQ0EgLSBS
MzETMBEGA1UEChMKR2xvYmFsU2lnbjETMBEGA1UEAxMKR2xvYmFsU2lnbjCCASIwDQYJKoZIhvcN
AQEBBQADggEPADCCAQoCggEBAMwldpB5BngiFvXAg7aEyiie/QV2EcWtiHL8RgJDx7KKnQRfJMsu
S+FggkbhUqsMgUdwbN1k0ev1LKMPgj0MK66X17YUhhB5uzsTgHeMCOFJ0mpiLx9e+pZo34knlTif
Btc+ycsmWQ1z3rDI6SYOgxXG71uL0gRgykmmKPZpO/bLyCiR5Z2KYVc3rHQU3HTgOu5yLy6c+9C7
v/U9AOEGM+iCK65TpjoWc4zdQQ4gOsC0p6Hpsk+QLjJg6VfLuQSSaGjlOCZgdbKfd/+RFO+uIEn8
rUAVSNECMWEZXriX7613t2Saer9fwRPvm2L7DWzgVGkWqQPabumDk3F2xmmFghcCAwEAAaOCASIw
ggEeMA4GA1UdDwEB/wQEAwIBBjAPBgNVHRMBAf8EBTADAQH/MB0GA1UdDgQWBBSP8Et/qC5FJK5N
UPpjmove4t0bvDAfBgNVHSMEGDAWgBRge2YaRQ2XyolQL30EzTSo//z9SzA9BggrBgEFBQcBAQQx
MC8wLQYIKwYBBQUHMAGGIWh0dHA6Ly9vY3NwLmdsb2JhbHNpZ24uY29tL3Jvb3RyMTAzBgNVHR8E
LDAqMCigJqAkhiJodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL3Jvb3QuY3JsMEcGA1UdIARAMD4w
PAYEVR0gADA0MDIGCCsGAQUFBwIBFiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0
b3J5LzANBgkqhkiG9w0BAQsFAAOCAQEAI3Dpz+K+9VmulEJvxEMzqs0/OrlkF/JiBktI8UCIBheh
/qvRXzzGM/Lzjt0fHT7MGmCZggusx/x+mocqpX0PplfurDtqhdbevUBj+K2myIiwEvz2Qd8PCZce
OOpTn74F9D7q059QEna+CYvCC0h9Hi5R9o1T06sfQBuKju19+095VnBfDNOOG7OncA03K5eVq9rg
EmscQM7Fx37twmJY7HftcyLCivWGQ4it6hNu/dj+Qi+5fV6tGO+UkMo9J6smlJl1x8vTe/fKTNOv
USGSW4R9K58VP3TLUeiegw4WbxvnRs4jvfnkoovSOWuqeRyRLOJhJC2OKkhwkMQexejgcDCCBbcw
ggSfoAMCAQICEHgDGD3+WNDO2k205RT0B5YwDQYJKoZIhvcNAQEMBQAwTDEgMB4GA1UECxMXR2xv
YmFsU2lnbiBSb290IENBIC0gUjMxEzARBgNVBAoTCkdsb2JhbFNpZ24xEzARBgNVBAMTCkdsb2Jh
bFNpZ24wHhcNMjAwNzI4MDAwMDAwWhcNMjkwMzE4MDAwMDAwWjBSMQswCQYDVQQGEwJCRTEZMBcG
A1UEChMQR2xvYmFsU2lnbiBudi1zYTEoMCYGA1UEAxMfR2xvYmFsU2lnbiBTZWN1cmUgTWFpbCBS
b290IFI0NTCCAiIwDQYJKoZIhvcNAQEBBQADggIPADCCAgoCggIBANx5zG0G+W274FYEbH/gdcwt
BUnoS9xU7Ft3lXK/f2KdhamKJFBfU+XbdG+kKVsTKgmtmsUvwvd2O6FFRqpD5iT+K7BvMnAZRlp5
Ji/8PX1fZMtXzGFhqNmVbuOVoG5/RxIY1u8DyfuK+pq9ghWpVXdLEU9Z4GvDcfMM2FTVgWg+E7kV
LoeKPEQnNmIkbvgsBXIwYb1CkSPEnSWn2VSaFKMxrYB5DKdjbJijrFdHMx9lluHQ0jXa+XH3oaYl
tUFd3z5g2NH2n6XyuMwTqo/5sm7hgy2T3T6FGt3osVwmActJhfz80tR/hWKGdPnL7DUiogwwjzur
eetW8vpC8+35H0WJQCmt6pJ06lL9VrQr2qLtdcJuq85SkEv23vBJj5pI1IgZbUXmzIy53WRgYAJA
+LnPvFjrPYW5xgrTnAdmj8cYOSNG4Tweoy9QYZILPSts8aNHOFeRqw2Pxp1NBNImUlzlpf0qLRYq
AWnnqX3hNrexKsXZsY29uYvOzIuhPgtIzVCVNMTYCFnYayb0vvXUIhcAV8mumwQwM58L+99Woslu
VHbasZdiJ1kPEYoiG2SWP6jxtyRKjTxTfG2Ddj2yJkhz9UQWAS0JKo4WllDQcwZduyJIgkwKRlo/
gP9c8vKarCwI4Nbq8BI4gU+mEO1Gq8wWnAvPZKaZAoVEZ0at/U3nAgMBAAGjggGNMIIBiTAOBgNV
HQ8BAf8EBAMCAYYwKQYDVR0lBCIwIAYIKwYBBQUHAwQGCSsGAQQBgjcVBQYJKwYBBAGCNxUGMA8G
A1UdEwEB/wQFMAMBAf8wHQYDVR0OBBYEFKCTFShu7o8IsjXGnmJ5dKexDit7MB8GA1UdIwQYMBaA
FI/wS3+oLkUkrk1Q+mOai97i3Ru8MHoGCCsGAQUFBwEBBG4wbDAtBggrBgEFBQcwAYYhaHR0cDov
L29jc3AuZ2xvYmFsc2lnbi5jb20vcm9vdHIzMDsGCCsGAQUFBzAChi9odHRwOi8vc2VjdXJlLmds
b2JhbHNpZ24uY29tL2NhY2VydC9yb290LXIzLmNydDA2BgNVHR8ELzAtMCugKaAnhiVodHRwOi8v
Y3JsLmdsb2JhbHNpZ24uY29tL3Jvb3QtcjMuY3JsMEcGA1UdIARAMD4wPAYEVR0gADA0MDIGCCsG
AQUFBwIBFiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzANBgkqhkiG9w0B
AQwFAAOCAQEAOvlzQO2Pez2rAiyHFDhN+zIE3IAHKOqW95dgxyJ9V3UxPSBeZXXZkKQY2kO9Deov
mLViMFmf8R/ne8o8wnaznibmnwJXk9q5bnEFA152ZycgVneRnYzLOBWwhYlkoCQ8sZigV0uF9rCW
p8eJVbuF43YVo+7hRUdSeA4VOBBi/rzTJ5EQ93c8jdu5rXyxhGfl3NQWpXSudtTqLa9NbVDAx6TV
Pz1zq0+Vfwn4/FOfdhRDPPGFhHOp2YORVrkWlQcSW6Dr6Y7qPsbJFcJFE1qLhBJJ3vhy6Ex6Jegf
5moEbkl0TMRcwmlIpuWEPTwoiQYYVL3mNkUHH3nMous6itfAljCCBsAwggSooAMCAQICEQCC5e3V
cwjUz2NrpgAMsxccMA0GCSqGSIb3DQEBDAUAMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQKExBHbG9i
YWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIFNlY3VyZSBNYWlsIFJvb3QgUjQ1MB4X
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
BxMGTWluYXRvMRwwGgYDVQRhExNWQVRKUC03MDEwNDAxMDIyOTE2MQ4wDAYDVQQEEwVIQUdJTzER
MA8GA1UEKhMIS0FaVUhJVE8xGDAWBgNVBAoTD05FQyBDb3Jwb3JhdGlvbjEXMBUGA1UEAxMOS0Fa
VUhJVE8gSEFHSU8xJTAjBgkqhkiG9w0BCQEWFmthenVoaXRvLmhhZ2lvQG5lYy5jb20wggEiMA0G
CSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQDKuiBlmNPtapAtHdggySGKKkFes02rTa0XxDr0DFZH
PbaX8pRTH5AL8v564OoPCb6v7GTiR01S9RKRT/UCDV/heMw1Jwx3KdCWnCjGBImucVnGd9HOKWzd
6uFNZ28CqYfVFxJxqn/w9r4+zbO336MCGVDsFzsZNuRkxRlgLe0sk4UVCF46uztTNrxO+8uc9WIy
clM2KS9n3bM5MI27+tRHNMNat6m21DBRdsZTowPUWI4qOZqFfXjKWMKv6Sj+YFqcnCV7eG0NYnGw
QLmevTnFYgWkMQxlu0fbCuIawW5e5ljjT9e13WFq2pTpwreKrkTBVhrt2J13Jqfck2sUjRURAgMB
AAGjggIPMIICCzAOBgNVHQ8BAf8EBAMCBaAwDAYDVR0TAQH/BAIwADCBlQYIKwYBBQUHAQEEgYgw
gYUwRwYIKwYBBQUHMAKGO2h0dHA6Ly9zZWN1cmUuZ2xvYmFsc2lnbi5jb20vY2FjZXJ0L2dzZ2Nj
cjQ1c21pbWVjYTIwMjUuY3J0MDoGCCsGAQUFBzABhi5odHRwOi8vb2NzcC5nbG9iYWxzaWduLmNv
bS9nc2djY3I0NXNtaW1lY2EyMDI1MGUGA1UdIAReMFwwCQYHZ4EMAQUDAjALBgkrBgEEAaAyASgw
QgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9y
ZXBvc2l0b3J5LzBCBgNVHR8EOzA5MDegNaAzhjFodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dz
Z2NjcjQ1c21pbWVjYTIwMjUuY3JsMEkGA1UdEQRCMECBFmthenVoaXRvLmhhZ2lvQG5lYy5jb22g
JgYKKwYBBAGCNxQCA6AYDBZrYXp1aGl0by5oYWdpb0BuZWMuY29tMB0GA1UdJQQWMBQGCCsGAQUF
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
kwVwpO+eAAAAAAAA

------=_NextPart_000_00BA_01DD80B5.A5356A00--

