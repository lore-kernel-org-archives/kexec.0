Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 850DB606A31D
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 11:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eQrfhnSW;
	dkim=pass (2048-bit key, unprotected) header.d=bmwtechworks.in header.i=@bmwtechworks.in header.a=rsa-sha256 header.s=selector1 header.b=C/pCgj85
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Oy2dDlsjQ1KMidSbpqbGnZCrJ2kh48gBqCleEH72FCc=; b=eQrfhnSW5Rx3CQ9nBLeGmC9cJM
	lRcnB26NQiqmMlafSLkBsOnmJRPUfciaQ/67Nv9eblMB28ctu0Ui0TJS0wxAE4khY9eUBr1wXo3Ca
	aDPfIr2GaxNABYMW86JIJHm+9xHZI4SsdhBAuREkyHctp8Fiv195XmOUKOMmbJq2UjiIymQLWuXuz
	/u2AzF1FVSMGnvdhhAf08zlNsQnOLALbGMjHdldZbj3oeWWT+ObyVBz8HogVo6C9E2ddjAEdpZcOB
	jEKsTZSbTUtIED64GZ+V3M9lo7Um8UJ7zwa6EZLY/75mkiGVSI42ExYkf54jxRxj7QMMChIafY1Ji
	xVa0vABQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFpW-0000000BoMI-11yG;
	Wed, 09 Dec 2026 11:27:26 +0000
Received: from mail-southindiaazon11011048.outbound.protection.outlook.com ([40.107.57.48] helo=MA0PR01CU012.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFpO-0000000BoGz-3e8j
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 11:27:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dHmLgUI+6j7x10309Lv4239YzkTzilXaZCA1jtXfPYJJJKmnDbkWlZuJd6W+N8iNwazb/6eMn8JqDqhyumL9WAo7Zjer8Nt3vMA8r/pbmCYVB8ksYic4gPCfsDgiR74M0yWSLvOlzip8VDljLx4TBqE3KEdhQS5aD99tiaLvCoUA3coe7L2Z7411d3dYnGaT6Y1Vf+qgf/TwxIM8uwu77CRz6lJyFokREXFSv0VSVmZ95/kFLvSVCC5XIRNxsVDW62WAsrczk6JMOGln2nY/bZV8DQWGpUvWQSwvJ6XWp379TK07InrGkYFDC/1ihCJGp/nWpq/7eXQSIjyuDschaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Oy2dDlsjQ1KMidSbpqbGnZCrJ2kh48gBqCleEH72FCc=;
 b=YY8Uy0ZrZHjHBOXbqEsGuGR4qJzms3SFGVxPnqPygh5chEaT6Oo613gAWGk6skZtz+f+lpVCFmUaXEQanA6XZ5Fclb2SmJ9W9k9zv91/EDcyyobvqDdw0+Or3aRm/YJZ3iK+ZzSrITkOWtDuZEVothJ/ElNUD5E2Ltr0qSKjr1BeFxMeH7dHErS6U/D9SDEtYLcVgy9BHwHKME9tiga/yJ9zcV3bHVu0B213OfG40gJiM5Qs2ZFoGZzl1k14YZO4LWYUvqxTVVz3zorFYFcH6gplAowGctUD2juAESAk0EuHYfrMEaUAZRWH+kZ0pZJH1B8cAlKnu6fKPaFRH4cfTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bmwtechworks.in; dmarc=pass action=none
 header.from=bmwtechworks.in; dkim=pass header.d=bmwtechworks.in; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bmwtechworks.in;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Oy2dDlsjQ1KMidSbpqbGnZCrJ2kh48gBqCleEH72FCc=;
 b=C/pCgj85Xw0+wwE5QL5CilPzuEuH3SjaGzp9YUjrT7Vf51pUJGGQwvsOxpp+EnliqLp49ZHeuTkxBRHjVKDudVYMMEO9L6ULMtALTYjg2oMZDcvN5Cds+qcDJkemAEEQPfyd9rcSV1D7SXmPsNBKi64pTUvhyTD03hvYElYkZAe8dZ4ioIkYW5+y5bbZaMNL8Fg2zbDztXom2trd2GpEFyz5xOmFIIhGgulpv/Q7fir+qq/IdZGPm4MewiMaxVA+3ua8yreQDd32Gv6a928DQLSFHRAD4ZQUSA9dXSmDHd2Pe8fxty4v5K0mDCjhkRpzKcHxmpepeL/l9H9wSBbyrw==
Received: from MAXP287MB4240.INDP287.PROD.OUTLOOK.COM (2603:1096:a01:15e::13)
 by PN2P287MB0562.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:158::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 11:27:04 +0000
Received: from MAXP287MB4240.INDP287.PROD.OUTLOOK.COM
 ([fe80::a6de:34f0:e60c:2ebc]) by MAXP287MB4240.INDP287.PROD.OUTLOOK.COM
 ([fe80::a6de:34f0:e60c:2ebc%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 11:27:04 +0000
From: Suresh H A <Suresh.HA@bmwtechworks.in>
To: "kexec@lists.infradead.org" <kexec@lists.infradead.org>
CC: "k-hagio-ab@nec.com" <k-hagio-ab@nec.com>
Subject: [PATCH] Fix resource leaks on allocation and parse errors
Thread-Topic: [PATCH] Fix resource leaks on allocation and parse errors
Thread-Index: AQHdh89GoNxmpYNKOkO3KZWX4R+sVQ==
Date: Wed, 9 Dec 2026 11:27:04 +0000
Message-ID: <MAXP287MB42402256CA11C2CB09700E87EE552@MAXP287MB4240.INDP287.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bmwtechworks.in;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MAXP287MB4240:EE_|PN2P287MB0562:EE_
x-ms-office365-filtering-correlation-id: 74ec3a92-8241-4408-19c9-08df55e759d0
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|56012099006|6133799003|261009223027099003|18002099003|55112099003|261022075727099003|261028144727099003|261102123227099003|10067099003|261021121427099003|261026140227099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info: Dx8QTJLE1/mEhx3d0xH9QKwURhoc6xDClJTbUhK+EyclVgacm6Erulzo549yZD1KKo+8rsg65QSwqOIuL4O2cwZGMkMscP/coyn7a/WjBrAR0OXuPp2PrkBjusk3jQ37ndE+dWyKQxh4yI7gSSbbkH1/99MFSOYEjGzLPhGluOM1r7sme7VaeDzw0gqBdH7+SLJny9D2ABIxqFlPdws9RkcgnF0VmuQg8uEQ6/JBZP8Xx63SAEXTlju0qf2UzlALewxhmMPpdlNmMzeSHSc1gCj4ZCziT89qJpXT5TQy8VqJS9T/EirOaQRodKieJaDktIcSKXUo8Np3dID+mDdcmyMj37nMouFk1vpyrQx7QgFlwMwmqWx12FFk6dKEhea7gmlP78lbSTiJ/FvAhsXervWSXukT22xyqU9MiO0nEX5xW2MShtrbkTjZEzbUf0PoXF9JZZBcwfYtqlGrZ4fk6F9JcOxsn/Fqz4N0JzWvItLz9ea4B+LQizlysbD3rNU0QnxeozMaGyHCG8GuuFe2tt24xap2Zpf5Au/Khc6fjdpfOiWjkdGg7ALz1LzBAHBde662GeQvrwZ72FBIsWq2JuyydHwgDKB7nLyZ06r8V+CD6mSurSjjPb/CIXLuqA9nItsNrfEeq92TE3DurYoX6MKQ8XIk2Nvf/fep3Vd6JptUW93BJjcpcZlW16aMIvgHBUY7Dy5oF2Wi72cyaovlH37103ekwwA7ngk7t7GgLuk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MAXP287MB4240.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(56012099006)(6133799003)(261009223027099003)(18002099003)(55112099003)(261022075727099003)(261028144727099003)(261102123227099003)(10067099003)(261021121427099003)(261026140227099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?AbBUJ2ajvvI1h5ZNJ6cNo5ROcI1O4ybvYSHRS23JIuEhiuVXFpIVJGfeYR?=
 =?iso-8859-1?Q?vR7Q57Xhc3zUgm+snFrMmPcjvdCH8/VL5xYWbNbnCc1dLqq1soqkj0JePR?=
 =?iso-8859-1?Q?ngP1hB+G/5mIT8WVp1RJXrncz5in9SGNgj/DGz8SFh7RZz8ars+j3quBcJ?=
 =?iso-8859-1?Q?l6PRvOtaGI0jltDn7vl5jm8LS/ov+bfu6R2HqQ0fSFNBRDfcFeibxyVr85?=
 =?iso-8859-1?Q?SwbgSrlge3biTwVKZhdtMiHyk8s2isTQpTbHWmV6iy0yFR73U5xnhnpkDy?=
 =?iso-8859-1?Q?vV6SwX3jDhPuFtVTs1bVpxpFo/5LJg4Ob5ss2l01DyotbvXoJlskgJ3ED2?=
 =?iso-8859-1?Q?Z3CHQdCHkNXVSzV9CzOsDj24rtnBJh1JPC5qYFn2gqTrkhmCUxq/WMRfvL?=
 =?iso-8859-1?Q?lPzHfNCXoihpSJGfgc116lS1rSL1Gn1Nm2LxqDvvaJaBwiVy9//c6St7d3?=
 =?iso-8859-1?Q?ORcYvKC21KfTeqFEQAwnPkl2ixne4TMPDglJoun24VEtkhsP+tucfW6i4G?=
 =?iso-8859-1?Q?LsuXrJN1+u65e6f4T/9BDvDeb23WbFJZ1njNtgFacwYJMwFxa2y9e3Ii+3?=
 =?iso-8859-1?Q?+Gll4yO3UY8+gofllZErWon5DrKlArrHkENvMUlDQxWbw5Kfbiwk2UOv5L?=
 =?iso-8859-1?Q?iHfyRChbuuurUgCsVs+tKRx0RiovCNyQjCz/xqCAT7QuffG3hocMOTPH1D?=
 =?iso-8859-1?Q?UgEp0V0r152DNMt8u1WPE3qM0t+7RHD3c9y2q0v2JEkDIyjvp6pljGysVx?=
 =?iso-8859-1?Q?rJSQzcE8krFHjtXZ1mQirz3ml8+yigaRo7YAwhk517oWH+fOUqOSM4B/9I?=
 =?iso-8859-1?Q?1t0QbdoSGUxK7HCOdCuQxHp/qd7AcK2LgTR/L84J2SKV41HJXYKQTwYYn6?=
 =?iso-8859-1?Q?K5nnGV/88RPoFHIs66fbmmacFfA/svI5EfjavqtxBLZyvG/8iy8wGJOFqh?=
 =?iso-8859-1?Q?tAkFdrd83jsy0bVzc/mVUp2DHC9DgyFf7kNBcgSdZwH6Eq9LAzFERc2Zr0?=
 =?iso-8859-1?Q?9RzNBSsIgm26OzxU75igNXwB/+ot7kG4klPemGv9hDJp5EnYe07W1kxtBr?=
 =?iso-8859-1?Q?/aZldPJbbIMizjXeExAf+u/8IR1fogcgQLrFroL7wHq4WXyBpqBF1Aj1um?=
 =?iso-8859-1?Q?V36BR/i+sXks25Y4bGd1jEYlSzp2BfvG2aoV/Z2ALGBS+EfxN6asy3AG6V?=
 =?iso-8859-1?Q?e80qKiSfu8QEBWFXBSsE+k4tDeSX9UX/suzqQqfKJrG+RDH5QOWxDJKZfT?=
 =?iso-8859-1?Q?7qvb6+CEpS366xxXT0sCwGOGu2wTL/SVUWXYcjwik+enpmI+oExE6s66Ij?=
 =?iso-8859-1?Q?rUZeOKg0n2joh31vLT99IVR9ImmTr00zgdw4ipcJfEnu0BNGUBk3BmSi1X?=
 =?iso-8859-1?Q?+a5Cj0yCuLhGqASVxTwRW9yjYbxcTvMdOxym6gGuq+KdROjrqMEQLCnoVL?=
 =?iso-8859-1?Q?4yo6AoACPlZ7R/UQE80RcF7FCxpr5JWCcffi1Tm8MIvo8+fcAD/+BmdIbS?=
 =?iso-8859-1?Q?J3xaw4zLUJ2969UhsAfljaIoeLj/9yfzAWM1ow7PsxKy4NbrCS39P2+7GL?=
 =?iso-8859-1?Q?0cjpm/bNEBU1bzyna83zjo4jnYckW+63lQJdcbK0pWJgwG5YsGRVvnuFv+?=
 =?iso-8859-1?Q?+NVyJbE7HIKOxGg3VHgqDSfG4Yzj9FpmCQ/FVIi+nt9oXP1PacfPfFFyuU?=
 =?iso-8859-1?Q?gEFyCgoepCTZBgAb3m/liNPJU/JkRKqwJADXgeW1+bGu0Ke9PSOVICtwm0?=
 =?iso-8859-1?Q?Tl75ZMmdA03b0JoFNeVCbNLb30Po6Axv0mvA2I/s40T4xNzUGvF4YdziiU?=
 =?iso-8859-1?Q?8MpPq3N+RBI+fTViKST6jzT28ESrwBs=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: bmwtechworks.in
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MAXP287MB4240.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 74ec3a92-8241-4408-19c9-08df55e759d0
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 11:27:04.2233
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 970fa6fd-1031-4cc6-8c56-488f3c61cd05
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: d/ukx/J79IHt1Mpvh7YYUcJCDPp2xm53n3WFSqlUKX/ZT6jjAAwRD/SnAE9kru5JlbC9zAZXtn1UxI8rGtz34dCf4R96a7MGGzgY72Qo1jI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN2P287MB0562
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_032718_958427_21420443 
X-CRM114-Status: UNSURE (   5.24  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kazuhito,=0A=
=0A=
This patch fixes several resource leak issues that can occur during allocat=
ion failures and vmcoreinfo parsing failures.=0A=
=0A=
Summary of changes:=0A=
Free the bitmap structure if bitmap buffer allocation fails in initialize_b=
itmap_memory().=0A=
Defer assignment of info->bitmap_memory until valid_pages has been successf=
ully allocated, avoiding a dangling pointer on allocation failure.=0A=
Preserve the original buffer when realloc() fails in write_eraseinfo() and =
reassemble_kdump_pages(), allowing it to be properly freed on the error pat=
h.=0A=
Close /sys/kernel/vmcoreinfo when reading or parsing its contents fails in =
get_sys_kernel_vmcoreinfo().=0A=
=0A=
These changes improve resource cleanup in error paths and prevent memory an=
d file descriptor leaks.=0A=
=0A=
PR: https://github.com/makedumpfile/makedumpfile/pull/22=0A=
=0A=
Could you please review this change?=0A=
=0A=
Thanks,=0A=
Suresh H A=

