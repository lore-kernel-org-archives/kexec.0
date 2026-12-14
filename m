Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330BB606A331
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 06:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RY09ryWu;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4pZ32J/q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R6Xt1A4+J9udHwPTlvFGFAhshNi2a9jVm1ziZGDX/CU=; b=RY09ryWunxtlCJ
	TM/xY61VCX4qBq8P24YIzDioS8D/lZuJWJNugnfRrvv+VMEPhdom4ItXy8KlDYlUy+lQZKzxz2+Bu
	xtFBh/64R81Q0eIE5QmEafIDQp4d+O6QZ+9zLJOwA8THFDgSl9pMJ9GITOyDnYg6Hn3sq354RjT5+
	nxJzbGu2K0HalSBxSLO7RtaKl5ldFX5Qaoqj0Wy6DRZl8tY2SKxwuVctx9fsoW6kaLsbofTqrTTCu
	dh+f65FRBM3tMJ4blDPqxt15ddyWLzv6YvNWTXD2HplYEh1QoGlp0o+4QFEi/dHKR00Sw3By70w3U
	WO9O5uzSQLowp2kcdhzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczgg-00000006LvM-1JVs;
	Mon, 14 Dec 2026 06:37:30 +0000
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczgc-00000006Luu-186K
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 06:37:28 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=R6Xt1A4+J9udHwPTlvFGFAhshNi2a9jVm1ziZGDX/CU=;
	b=4pZ32J/qa34UHOn6Uos/ianjQhSn+SYd7wvnis35sm2/NgMYeOHkp7opqdCgRrvDyRgNqd3+i
	6urMLN0nHhULOs2sy/it+Rl3UpoPgWDMiOq17ar67R/spoLtI5JLqhSWxh4nvW9LpO+oU3Wti1K
	OpJR1gyGIojrVE+TefFU67Q=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jnr6441whzpTKJ;
	Mon, 14 Dec 2026 14:35:40 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 8A8974056E;
	Mon, 14 Dec 2026 14:37:16 +0800 (CST)
Received: from [10.174.185.4] (10.174.185.4) by kwepemo200009.china.huawei.com
 (7.202.195.26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 14:37:15 +0800
Message-ID: <6e2e475d-6e95-4baf-a531-5b76d8e992b7@huawei.com>
Date: Mon, 14 Dec 2026 14:37:14 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] mm: memfd_luo: pick up seals added after preserve
 at freeze
To: Pasha Tatashin <tatashin@kernel.org>
CC: <rppt@kernel.org>, <pasha.tatashin@soleen.com>, <pratyush@kernel.org>,
	<shuah@kernel.org>, <akpm@linux-foundation.org>, <linux-mm@kvack.org>,
	<kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <hewenliang4@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
 <179721961025.2127881.7900370718141885444.b4-review@b4>
From: "longwei (I)" <longwei27@huawei.com>
In-Reply-To: <179721961025.2127881.7900370718141885444.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_223726_982369_E79A1F04 
X-CRM114-Status: GOOD (  16.60  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

Thanks for the suggestion. I agree with the general direction: consistent=
ly restricting what can be done to a preserved memfd would remove this cl=
ass of corner cases altogether, instead of chasing each of them individua=
lly.

Looking at the current tree, much of this is already in place: SHMEM_F_MA=
PPING_FROZEN (set at preserve, cleared at unpreserve or, across kexec, at=
 finish) already makes ftruncate, fallocate and writes past EOF fail with=
 -EPERM while a memfd is preserved. So the remaining gaps are seals added=
 after preserve, and in-range writes / writable mappings.

Before I start on an implementation, a few points to confirm:

Should in-range writes and writable mappings also be blocked while preser=
ved, or stay allowed? The folios are already captured at preserve, so lat=
er in-range writes would be carried over naturally; I want to know whethe=
r the intended invariant covers content as well, or only properties like =
size and seals.

Should F_ADD_SEALS on a preserved memfd return -EPERM for all seals? Note=
 that adding F_SEAL_WRITE already fails today with -EBUSY because preserv=
e holds references on the folios; if the frozen check comes first, that e=
rrno becomes -EPERM. I'd lean toward -EPERM for consistency with the othe=
r frozen-path failures, unless you prefer otherwise.

Since the restriction rides on the same frozen flag, it would also apply =
after retrieve() until finish(), like the existing restrictions. I assume=
 that interval is intended for seals too, and will make the selftest cove=
r it; please confirm.

For implementation I would put the check in memfd_add_seals() itself, key=
ed on the shmem frozen flag (generic shmem state, so no LUO internals lea=
k into mm/memfd.c). Any preference against that?

Once the scope is clear, I'll replace the freeze-time re-sampling patch w=
ith one that rejects these operations while preserved, and convert the se=
lftest to a non-kexec case in liveupdate.c as you suggested.

I've also replied to Mike's review of the current patches separately and =
mentioned this direction.

Thanks,
Long Wei

=E5=9C=A8 2026/12/14 11:40, Pasha Tatashin =E5=86=99=E9=81=93:
>> A seal added to a memfd after the memfd was preserved with a liveupdat=
e
>> session is accepted without any error, but the seal is silently gone o=
nce
>> the kexec handover is over: the retrieved memfd no longer has it.
>=20
> Thanks for catching this!
>=20
> I think the right approach is that once a memfd is preserved, we should=
=20
> not allow altering most of its properties or performing most file=20
> operations, such as resizing and punching holes; adding seals should be=
=20
> disallowed as well.
>=20
> There are many corner cases that become much easier if we consistently =

> limit what can be done while a file is preserved (from=20
> LIVEUPDATE_SESSION_PRESERVE_FD until FINISH after kexec or cancel on=20
> unpreserve).
>=20
> That also means the test doesn't need a new kexec selftest binary, we=20
> can add a non-kexec test case in liveupdate.c verifying that F_ADD_SEAL=
S=20
> returns -EPERM while preserved and succeeds again after unpreserve.
>=20


