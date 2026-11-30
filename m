Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E39C606A325
	for <kexec@archiver.kernel.org>; Mon, 30 Nov 2026 01:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zRp3q+Us;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=VkZWYolL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5p++3BbZOLiKFbBt2uiAD5N5qNjI2HzPqHxBDD9tzVM=; b=zRp3q+UsIhoy8D
	nDBFMnvj44WRNVEefqImyReagX2nNiqCKY7OTan4LdpzwFp33WEZfNmKrzLXYYzBiI1kC//JiPyRy
	30qhMBLmc8jjonTlmO2RJzA+Dhhg+OCWNTyO7orY3qlZXvpW4EoqVvq0SzsV3SBpbPRT7bIgZ06Rf
	UChkxOIxoYPUazhJQ6X//UaYBdmYhozZe4JWBNh5hqpBsI8CRDy6GGenYzInOCurxVD+b2U2nO17j
	oMv7F15m6NIs3iRqVTvEIPVidW+hLjjzHpVQ8fK4bBjNc0r/a6zBanG+TAufYBtjeHexZINFJ6trZ
	GKKY36IWLFVWRVeiC4gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqOM-00000002rOk-2jUL;
	Mon, 30 Nov 2026 01:41:18 +0000
Received: from canpmsgout12.his.huawei.com ([113.46.200.227])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqOJ-00000002rNk-0udb
	for kexec@lists.infradead.org;
	Mon, 30 Nov 2026 01:41:17 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=5p++3BbZOLiKFbBt2uiAD5N5qNjI2HzPqHxBDD9tzVM=;
	b=VkZWYolL02ByufeWnvE9r7iABd+JU4XlDkQhLHOSTErLZpTvjq8z2wnPI3elMHn1D+HXM/pvT
	701zkhz8mqS+DenX3TWIQ/GXiHi7ga3ihpWbDn3llWT/eKXitPj2d+L4iBegbU+Tp4hCgB9R2bv
	aIEcStDHTnUGpD34crCAm8A=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jd6Cj4XWsznTZb;
	Mon, 30 Nov 2026 09:40:17 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id EA88D4057A;
	Mon, 30 Nov 2026 09:41:03 +0800 (CST)
Received: from [10.174.185.4] (10.174.185.4) by kwepemo200009.china.huawei.com
 (7.202.195.26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 09:41:03 +0800
Message-ID: <f1a2bae7-eacf-47d2-928f-a801fd7374f6@huawei.com>
Date: Mon, 30 Nov 2026 09:41:02 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] selftests/liveupdate: add seal-after-preserve kexec
 test
To: <sashiko-reviews@lists.linux.dev>, <rppt@kernel.org>,
	<pasha.tatashin@soleen.com>, <pratyush@kernel.org>
CC: <shuah@kernel.org>, <akpm@linux-foundation.org>, <linux-mm@kvack.org>,
	<kexec@lists.infradead.org>, <hewenliang4@huawei.com>
References: <20261128072444.1114964-1-longwei27@huawei.com>
 <20261128072444.1114964-3-longwei27@huawei.com>
 <sashiko-outbox-239362@kernel.org>
From: "longwei (I)" <longwei27@huawei.com>
In-Reply-To: <sashiko-outbox-239362@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_174115_802734_2A7C3936 
X-CRM114-Status: GOOD (  13.25  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the review. This is a valid point =E2=80=94 32-bit architectur=
es
using the generic syscall table (riscv32, csky, nios2, ...) only define
__NR_fcntl64, not __NR_fcntl. I'll send a v2 of this selftest patch with
the fcntl64 fallback added.

=E5=9C=A8 2026/11/29 15:27, sashiko-bot@kernel.org =E5=86=99=E9=81=93:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selftests/liveupdate: missing __NR_fcntl64 fallback in
>   LUO_FCNTL_NR
> --
>=20
> commit b099e7f10e3cdd248ce57bd488ae708e0afbe3d7
> Author: Long Wei <longwei27@huawei.com>
>=20
> selftests/liveupdate: add seal-after-preserve kexec test
>=20
> This commit adds a kexec selftest that preserves an unsealed memfd, add=
s
> F_SEAL_GROW after preservation, and verifies that both the memfd conten=
ts
> and the seal survive across a kexec reboot.
>=20
>> diff --git a/tools/testing/selftests/liveupdate/luo_seal_after_preserv=
e.c b/tools/testing/selftests/liveupdate/luo_seal_after_preserve.c
>> new file mode 100644
>> index 0000000000000..12e6731c9235a
>> --- /dev/null
>> +++ b/tools/testing/selftests/liveupdate/luo_seal_after_preserve.c
>> @@ -0,0 +1,170 @@
> [ ... ]
>> +/*
>> + * Prefer SYS_fcntl when the libc defines it (glibc, musl); fall back=
 to
>> + * __NR_fcntl which is the only name nolibc provides.
>> + */
>> +#ifdef SYS_fcntl
>> +#define LUO_FCNTL_NR SYS_fcntl
>> +#else
>> +#define LUO_FCNTL_NR __NR_fcntl
>> +#endif
>=20
> [Severity: Medium]
> Does LUO_FCNTL_NR fail to compile on 32-bit architectures that use the
> generic syscall table?
>=20
> In include/uapi/asm-generic/unistd.h, __NR_fcntl is only defined when
> __BITS_PER_LONG =3D=3D 64; 32-bit targets such as riscv32 only define
> __NR_fcntl64 (and SYS_fcntl64 in libc), as seen in
> tools/include/nolibc/sys.h:_sys_dup2().  Without falling back to
> SYS_fcntl64 or __NR_fcntl64, building kselftests on those architectures=

> fails with an undeclared __NR_fcntl identifier.
>=20


