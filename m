Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E366606A322
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 08:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OiLwgpO0;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=LK75EPMa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7uzJ84643tnXLEJb/gXDpSdOz5PBve0vAscDEkgFy/U=; b=OiLwgpO07Nmreb9YKPcKd6QAJT
	V/CKyLAvzlZkWTp2WXabj1uIdyaC3rSFMS2QK4+gETeb0RxS1MzPKfoegPU1MBfEumtQ/ydytrlel
	ERoX93Hi5XBcCmY8do5LgbPcGPJ0X/ipiXTZg8PvIJ7p19fWNaKJHEaPED1HXDpwNPxK9oDzI+BNO
	SHTu+b8DH/7/zxnqNRKJeCiyXw2yRhiUUNX+6l548pN4LjI0XajbNkfz7Kb6prNy1j4X7z+DT4/2e
	WKwN1CDO52Sbd+suHK7c0nJv92ew7zpNfUht97u0ya8osTCgJYMXSMIF+I9tl8EQWgQdrGyx21g+g
	otNk2Skg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ27B-0000000Dplh-3ngd;
	Thu, 03 Dec 2026 08:24:29 +0000
Received: from mail-westusazolkn190100000.outbound.protection.outlook.com ([2a01:111:f403:d000::] helo=BYAPR05CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ278-0000000DpjO-3YUo
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 08:24:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l62y9BSCBxnrOUi8RRY1Vusv2ms/ohcFQHXqDX1m3dF7XZMJoDznkSb864+XZfULOaQc568l3zMe4ZwytlOItUe2DuXYIotUZHBRIW8SSW749NwttiEUSHQ4RXVbhQpMrsfF2BmMkJKBvPusOACxKJf1/AZavH4Cz2Yo0QFA40Okis58aIkUqfBGeKOr6Raq2izl7noxO5PypcWpL/miyLKzjbSTvTNYthEj8PQZPXBERmwXk2Yrh57jYnAzZT1hi1l9KNmGlirC+H5S2u/f6ImIjPvOi+K+8HxB0AlPeK49r73olRGwBVufOVKsMpUPy80WzA9nVdazfp3ttTLkcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=7uzJ84643tnXLEJb/gXDpSdOz5PBve0vAscDEkgFy/U=;
 b=BClbkQRnu9UDEMjLagssajyBbzLIJhe5zFiOTpjV8+ywi8pn+zEKsQqiSWXYRv+HI/SOqoku+AIAZMthtJfEp/VqTQzgqWvYcdOTW283/aK2hGjXfBDoqti1leKUa8nN4vnNFp/BRA8Fe5Xpi91cUS31kGPqtYegQSN6L85+o43o0ynd+goME2wanOKqA+HK8iNxyH/6dikw2lYF5fhWgM/Cmv7etuAaRiXh05ytqHYW7gdyEGH04ETJJ2v3jkq4dQoHxMAcnHiwZFF4BeYA5dHzXAIb2oMnLzjt3rgnutKpP94Qm+PSyKvbuiSu6ROb6MW1c2yaXq5bL4BSAUlEZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7uzJ84643tnXLEJb/gXDpSdOz5PBve0vAscDEkgFy/U=;
 b=LK75EPMalZPkdvpYDjqKj8JMwGyVhFuJ4YkwGoDuCkY3gpTC/d7CGPCxqL8trgfO3oLyWQyK7yI5S7UIMuFabLPU9ijc4jSvDBFw9GeiXY1hMv0WrhD4lpdxUHFloz/Y9jm8qKnJ/+Q4ja+lMUxu75zuo/e9xA989G9ftAAnJbBYd+lJ86iknZyxrxBluhitL91pFS+Z4IyNGMVQf2shYPMy7WVHiEiyg5ebP+ijNkGjkPdLHrs+1i1oaxqmE0uTpl1exvBbaXVNfkEKB5RhWDBM5NluCdbPeFZSQb2IKdH9c3TavDnkNGJR28hfdRipLXX5he5WP6XfMacdVO7wGA==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by SA5PR05MB998314.namprd05.prod.outlook.com (2603:10b6:806:476::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 08:24:23 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 08:24:23 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Andrew Morton <akpm@linux-foundation.org>, Baoquan He
	<baoquan.he@linux.dev>
CC: Mike Rapoport <rppt@kernel.org>, Pasha Tatashin
	<pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, Dave Young
	<ruirui.yang@linux.dev>, Coiby Xu <coiby.xu@gmail.com>, Sourabh Jain
	<sourabhjain@linux.ibm.com>, "kexec@lists.infradead.org"
	<kexec@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 1/2] crash_dump: serialize access to dm-crypt key descriptions
Thread-Topic: [PATCH 1/2] crash_dump: serialize access to dm-crypt key
 descriptions
Thread-Index: AQHdgv+zRSFr8LuHo0KZGGCY4N7Y0g==
Date: Thu, 3 Dec 2026 08:24:23 +0000
Message-ID: <20261203082421.1165497-1-x-professor@outlook.com>
References: <20261203082410.1165407-1-x-professor@outlook.com>
In-Reply-To: <20261203082410.1165407-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|SA5PR05MB998314:EE_
x-ms-office365-filtering-correlation-id: 2827c95c-a750-426f-f4c7-08df5116d5ef
x-ms-exchange-slblob-mailprops: WaIXnCbdHrO+2YmbT5jW+WUSUt4IT5vRA5WI9O8vwhppp8kPO5Nekom5Wn7uATOJN+uvRG1xM95JlrTDb4CSBVHw2Wa2OWa2DicAEeyA+dbMqzp/1sQgQOIicWa7uTdRFw3wNY0kBcm6ULZWXxp/iCkzyEQCvRfZSlNPn9LNgIbyFjnmBOaav1Qt25RtCZhjV7PNovRYV7yi6NbTo0btTSkOXcmNP1CHUmUIuiyU1F2tshMqA+tpHQ6yQcs8D35CtWxvsrGxUiOskzL6+ahuCy/WKkQQiGD2quGPe/BH2/VS0kYDyUSL0jUjSNPpIZHIFvzjS3bSIZejaHHzdHmXGvSIoSTVWG40q3xHL+TsdDyohIpubePBQEIZcYxYHQeY/z7PSLu6Kl11HGbVtUy3TWcpXRs1ux7qYk4x39fXYeHXYGc/KVM3zgtmUR2j1GccJr51ScTVZFFPKcbgsv6tJW4fM8wfRhXJa2WlHQU7w9vjF/m0For4JwHGuh66nCQZ5pxHpW1x9GMfAmiraPyhGJCvwO/E30A1U89nLgnI101I6I/I0BFCTF30y/CV07lqzZpIF9uriPv/nGEKHmrqsmUkVgsERAsLFPYB/vL9nYNF3zNtQRegbBrhguNPsMW3Xso/SJDLjXf/FCe2RTsPMqOq7m9EN0Jhw+0H0W5hIr1yScJFgF2/NymcntzjMw90spoQuKIRQaAfPNuQ0blg/lv2gx/3bdvOa54zfWLNsgqJGx8eIfqH+/QuEzgtp68dSMdRAvhfZoA=
x-microsoft-antispam: BCL:0;ARA:14566002|25010399006|31061999003|4140399003|51005399006|24021099003|8062599012|38102599003|19110799012|8060799015|12121999013|15080799012|41001999006|22091999003|24121999003|12091999003|40105399003|26121999007|102099032|440099028|3412199025;
x-microsoft-antispam-message-info: =?iso-8859-1?Q?6ArJCCgl59YeGynBZ0WerFO3Cm08zKHP1OwjKNbaqRFz1rZm07AS2obAv3?=
 =?iso-8859-1?Q?2Me2iEbzX194G5oZvpudGF7zQlHiZO4/TcXtOZ7sii2aogQywoRTvAjZ0y?=
 =?iso-8859-1?Q?Kd1Bgjus1kmhvNUQjpJhq9YZgyiPzY3ywKja9mLVFo8sWGGVjdiSDUGsaY?=
 =?iso-8859-1?Q?wBI/XGP1GNn0/gHwhWthNRJjI+kAyOzPmxHcy7pq4hDVzJERBNkh6RUBzi?=
 =?iso-8859-1?Q?7UxClIeBHYdscXzBgkJMMBr+LbgWeyChT/zG4UWaA7Epe7Nbik1LnpLIou?=
 =?iso-8859-1?Q?Pjj4zwKNNaKnEnGw+A+Fc8nM7rSvYNk75FFYNyVxKOIURHL7EtFWUOgvb+?=
 =?iso-8859-1?Q?sh4DfmXJynF71mdaxeq3/MIwCsYTKj870NDYXKE47EdSQ5U0ws7kYzzqGs?=
 =?iso-8859-1?Q?u/cLBB9iKlSQ2KjUWEAmujOaDe8Rj38YmHEFIj198WRpp95Suou9VGozZH?=
 =?iso-8859-1?Q?4hAlH3iuz7WlsHWM5hY5IQTe92n++0jYvsezm8S8fxLE+JDMMX8AiXCxI3?=
 =?iso-8859-1?Q?/jDH2aov/YaPIRV4A3ZpA6zGXoR8WkDcXupNDAD15nyZqxlSw2Bc0aVCMC?=
 =?iso-8859-1?Q?bIvx0FlvRCHUBsS/BUYrmxwneE8ASweAm3/G8ZMRkY0iZSqdXbIV4oBjQ7?=
 =?iso-8859-1?Q?K/wIvW4ov8iTQIO4T2oWABgL3V0x01F4lkoS6RqmGZx9TDYF8mVnRHwUit?=
 =?iso-8859-1?Q?HmmlX2JTsZs+FUytOifSalnjfqQgb0soLmT1cIsINw246n8HFRNxGT48k6?=
 =?iso-8859-1?Q?r7H1s6046Pb5lhGQ3fIV3DVubH1QIfSFHTJ5uRfNF9BhWzmjxZAY3l1+Lq?=
 =?iso-8859-1?Q?t7GUKuhFXmA3Oifdm6uSeXtVz9njdIGVEMSNs0KZxeIxuW3EP/aAo2mf4+?=
 =?iso-8859-1?Q?KstQIkMCZ5chJF2cW3AMaAUTEZ/MDC4NiGNeSfeJOQ9Ip/Ftfa3L+yzeRn?=
 =?iso-8859-1?Q?WgoNNd1XTSvWkU+TkgiGXWnpyqVEuY0hG9H3JyE44zDoUB9WCvVYIikmXx?=
 =?iso-8859-1?Q?bVPuhsFbBLZCnrSv212//R3xOS/3EBrJgmmwPCFwJueVxDkSndrnaJAyC7?=
 =?iso-8859-1?Q?eRQphFSdScVppABVQ0ejNoI/JIiDPQavpQpaybYvsyhP6sXWI+D7Mn4Rwc?=
 =?iso-8859-1?Q?cJnh1iDho6mSujIxRNazabeWe7w81C++xJciNOVbGaiFWmcc25/t7Hvx99?=
 =?iso-8859-1?Q?iABt+hDqKc2A6TU1rVV5oTcZeG+cVq21p1k=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?28TvquP7NsLftDe2WMdF+TkKHSBkwD+pYnP728WORLqmvmtK7NyGi80BJW?=
 =?iso-8859-1?Q?n81sQnXtv+p+QVMnqgEP9qf4DROzfb3PltmLioTBBouO3bLPNyAvmX+o9L?=
 =?iso-8859-1?Q?Vn7s/owDE+zUZg7A7MPo7H7SteunFrO445VNYyNLjh67LKB1UQhtzLNzmN?=
 =?iso-8859-1?Q?sbwna2+/FKHBCyT/IOg0qG7+Ytn9NJizrlKWZj9TR++FAoVbjbyPlWW1P5?=
 =?iso-8859-1?Q?9zGv5lvfLdiRvzEWHhnypLJP/MclozDia11wgHy6ZM8GTwO+OndkDox6ou?=
 =?iso-8859-1?Q?TRE07y8XfW9Pb2puXchiRiL/kIKY8UZUwZ8n0KuMrfWv0yvcWxU60srKLy?=
 =?iso-8859-1?Q?UU4pQvQXXvUzkdWmxUzKCXmAkb6BS5gHqvWBDlMBR3meCR1uyDs/30WY5A?=
 =?iso-8859-1?Q?hzE0e+Xuv5Bv66ifF2KezCsNIHNAePT4v73/W02Un9NqwaUsdylbk9gJKq?=
 =?iso-8859-1?Q?xbf1xseNQzF5C9siDHN0AfOM7QIZLE6stcO4hOf6fIvK6Nfs3XB440pPSU?=
 =?iso-8859-1?Q?gZi8mS35sHnaBn0tJLMtS3msHalkQujUZXq9+ZtYu+TaIhN9Oa8V0JMSuh?=
 =?iso-8859-1?Q?gDKuY1VwKt7PBymg962BKmrNA3Xb3z20xaozFChhHRRIx6EqkUxakbIzE1?=
 =?iso-8859-1?Q?uemJmWwBOFkcQB1ufFfHagqi5HO9OtSVwdfh79tr0kVJ4HQjhDoAqkUU1O?=
 =?iso-8859-1?Q?zOR1zJcs1pP5PXdnTWV/rZBhbqQcHan6wt3soZ5FpDxfUrXiDhjuYXz+wJ?=
 =?iso-8859-1?Q?WeqB7opzzTXSlNhxhUXekb3T9Zo3aiR470A5tQ6xhWO8PBFcXNnKeG5wCZ?=
 =?iso-8859-1?Q?PUptd3HywqiWiuUKosqGaoeB/qOUVB92fCI3sURQdPSuX5NZhNSTkQKRYn?=
 =?iso-8859-1?Q?e+zPRdr8vduUNUPW0wxb+0QWauJTjna+hnWVn/waK3AA0jGD+RyN8MIEw9?=
 =?iso-8859-1?Q?XvKND2emyYj+CnRj7nhYFI/+riF+EAZR0sHtc+hrasZaYTrxGi1lgUPx52?=
 =?iso-8859-1?Q?meZBqx1vZY2WsXy/IbXlHvPUX2UGK8J59/n4JM/6qrH2eHEprbkOJ0nav3?=
 =?iso-8859-1?Q?+kLoDAJoJGpxjEF59q+aptOrDLN/8cteMZes4pVpV5nejQtp9Ow6V8QhfQ?=
 =?iso-8859-1?Q?Pnf//gXX9wva9oeHB/ydXH2ELWU3eRflVAO6xxxbObIY05mMKugPwEPRBu?=
 =?iso-8859-1?Q?h8ocOYIC7LQ2i11A95AeZTo/yZq9A37PNIZGUbBqjW2ezTyEEkp4AReOVS?=
 =?iso-8859-1?Q?bICAtfKCjND/w4KqgXzddO0y3qZo2xFwSVZVIyC0A7GJ0f+x2S7mBAsbzc?=
 =?iso-8859-1?Q?iAayD6RfO6TazAcli+mXGgDxIzqdPpu3A+4W9keM8tA3JSY+1yw54FiHDB?=
 =?iso-8859-1?Q?VV+QN4H3IlPfd2wCRlRXsCFA/okZqRhuEFYlCZM/nEr4HUD0Ol8/E=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 2827c95c-a750-426f-f4c7-08df5116d5ef
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 08:24:23.0215
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PR05MB998314
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_002426_918887_6E3C1EC9 
X-CRM114-Status: GOOD (  14.42  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

configfs serializes attribute I/O only per open file:=0A=
configfs_write_iter() and configfs_read_iter() take the mutex of the=0A=
configfs_buffer attached to that file, and flush_write_buffer() takes=0A=
frag_sem only for read. Two file descriptors for the same attribute can=0A=
therefore call the item's ->show() and ->store() concurrently.=0A=
=0A=
config_key_description_store() frees the old description before=0A=
installing a new one, and config_key_description_show() formats the=0A=
same pointer without any locking. Concurrent stores can free the same=0A=
string twice:=0A=
=0A=
  BUG: KASAN: double-free in config_key_description_store+0x91/0x130=0A=
  Free of addr ffff8881085b19c0 by task desc_race/324=0A=
   kfree+0x269/0x5e0=0A=
   config_key_description_store+0x91/0x130=0A=
   configfs_write_iter+0x322/0x4f0=0A=
   vfs_write+0x6be/0x11e0=0A=
=0A=
and a store racing with a show frees the string while sysfs_emit() is=0A=
reading it:=0A=
=0A=
  BUG: KASAN: slab-use-after-free in string+0x4a9/0x4f0=0A=
  Read of size 1 at addr ffff888108f4f100 by task desc_uaf/324=0A=
   string+0x4a9/0x4f0=0A=
   vsnprintf+0x396/0x12a0=0A=
   sysfs_emit+0x110/0x180=0A=
   config_key_description_show+0x3f/0x50=0A=
   configfs_read_iter+0x3b8/0x660=0A=
=0A=
build_keys_header() also copies the description while kexec_file_load()=0A=
assembles a crash kernel image. It runs under neither of the configfs=0A=
locks above, so a concurrent store can free the string while it is being=0A=
copied:=0A=
=0A=
  BUG: KASAN: slab-use-after-free in strnlen+0x6c/0x80=0A=
  Read of size 1 at addr ffff888106160100 by task dmc-check/320=0A=
   strnlen+0x6c/0x80=0A=
   crash_load_dm_crypt_keys+0x443/0xc10=0A=
   bzImage64_load+0xd7f/0x2be0=0A=
   __do_sys_kexec_file_load+0xa7f/0x1600=0A=
=0A=
Add a mutex to struct config_key and take it around every access to the=0A=
description. Allocate the new description before taking the lock, so=0A=
that an allocation failure also keeps the previous description instead=0A=
of leaving the key without one.=0A=
=0A=
Fixes: 180cf31af7c3 ("crash_dump: make dm crypt keys persist for the kdump =
kernel")=0A=
Fixes: 479e58549b0f ("crash_dump: store dm crypt keys in kdump reserved mem=
ory")=0A=
Cc: stable@vger.kernel.org=0A=
Signed-off-by: Yingjie Wang <x-professor@outlook.com>=0A=
---=0A=
 kernel/crash_dump_dm_crypt.c | 32 ++++++++++++++++++++++++++------=0A=
 1 file changed, 26 insertions(+), 6 deletions(-)=0A=
=0A=
diff --git a/kernel/crash_dump_dm_crypt.c b/kernel/crash_dump_dm_crypt.c=0A=
index c685497cd470..fcfc05edaadc 100644=0A=
--- a/kernel/crash_dump_dm_crypt.c=0A=
+++ b/kernel/crash_dump_dm_crypt.c=0A=
@@ -6,6 +6,7 @@=0A=
 #include <linux/cc_platform.h>=0A=
 #include <linux/configfs.h>=0A=
 #include <linux/module.h>=0A=
+#include <linux/mutex.h>=0A=
 #include <linux/sysfs.h>=0A=
 =0A=
 #define KEY_NUM_MAX 128	/* maximum dm crypt keys */=0A=
@@ -185,6 +186,7 @@ static int read_key_from_user_keyring(struct dm_crypt_k=
ey *dm_key)=0A=
 =0A=
 struct config_key {=0A=
 	struct config_item item;=0A=
+	struct mutex lock;	/* protects description */=0A=
 	const char *description;=0A=
 };=0A=
 =0A=
@@ -195,13 +197,21 @@ static inline struct config_key *to_config_key(struct=
 config_item *item)=0A=
 =0A=
 static ssize_t config_key_description_show(struct config_item *item, char =
*page)=0A=
 {=0A=
-	return sysfs_emit(page, "%s\n", to_config_key(item)->description);=0A=
+	struct config_key *config_key =3D to_config_key(item);=0A=
+	ssize_t ret;=0A=
+=0A=
+	mutex_lock(&config_key->lock);=0A=
+	ret =3D sysfs_emit(page, "%s\n", config_key->description);=0A=
+	mutex_unlock(&config_key->lock);=0A=
+=0A=
+	return ret;=0A=
 }=0A=
 =0A=
 static ssize_t config_key_description_store(struct config_item *item,=0A=
 					    const char *page, size_t count)=0A=
 {=0A=
 	struct config_key *config_key =3D to_config_key(item);=0A=
+	const char *description;=0A=
 	size_t len;=0A=
 	int ret;=0A=
 =0A=
@@ -216,11 +226,14 @@ static ssize_t config_key_description_store(struct co=
nfig_item *item,=0A=
 	if (!len)=0A=
 		return ret;=0A=
 =0A=
+	description =3D kmemdup_nul(page, len, GFP_KERNEL);=0A=
+	if (!description)=0A=
+		return -ENOMEM;=0A=
+=0A=
+	mutex_lock(&config_key->lock);=0A=
 	kfree(config_key->description);=0A=
-	ret =3D -ENOMEM;=0A=
-	config_key->description =3D kmemdup_nul(page, len, GFP_KERNEL);=0A=
-	if (!config_key->description)=0A=
-		return ret;=0A=
+	config_key->description =3D description;=0A=
+	mutex_unlock(&config_key->lock);=0A=
 =0A=
 	return count;=0A=
 }=0A=
@@ -234,7 +247,10 @@ static struct configfs_attribute *config_key_attrs[] =
=3D {=0A=
 =0A=
 static void config_key_release(struct config_item *item)=0A=
 {=0A=
-	kfree(to_config_key(item));=0A=
+	struct config_key *config_key =3D to_config_key(item);=0A=
+=0A=
+	mutex_destroy(&config_key->lock);=0A=
+	kfree(config_key);=0A=
 	key_count--;=0A=
 }=0A=
 =0A=
@@ -262,6 +278,7 @@ static struct config_item *config_keys_make_item(struct=
 config_group *group,=0A=
 	if (!config_key)=0A=
 		return ERR_PTR(-ENOMEM);=0A=
 =0A=
+	mutex_init(&config_key->lock);=0A=
 	config_item_init_type_name(&config_key->item, name, &config_key_type);=0A=
 =0A=
 	key_count++;=0A=
@@ -386,13 +403,16 @@ static int build_keys_header(void)=0A=
 =0A=
 		key =3D to_config_key(item);=0A=
 =0A=
+		mutex_lock(&key->lock);=0A=
 		if (!key->description) {=0A=
+			mutex_unlock(&key->lock);=0A=
 			pr_warn("No key description for key %s\n", item->ci_name);=0A=
 			return -EINVAL;=0A=
 		}=0A=
 =0A=
 		strscpy(keys_header->keys[i].key_desc, key->description,=0A=
 			KEY_DESC_MAX_LEN);=0A=
+		mutex_unlock(&key->lock);=0A=
 		r =3D read_key_from_user_keyring(&keys_header->keys[i]);=0A=
 		if (r !=3D 0) {=0A=
 			kexec_dprintk("Failed to read key %s\n",=0A=
-- =0A=
2.43.0=0A=
=0A=

