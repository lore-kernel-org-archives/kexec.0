Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E1F606A31A
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 01:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ux34sPJh;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=JCLgCJVt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e+CMt4oUGd+InbAKkHwkOdAtABSDxJCs6c9bgW4TMr8=; b=Ux34sPJhK9hwgk
	ZTf90D2Qv20eW66UX87LCzUaq/R/DYCX2/oVc38ieQmg2Aeg5yS3njA+lGTBwiaLssegXlkWzWPB9
	erAYA/Is1CndI1V/+JMTrIbMQ+HPSGX7RqbpoblmRbg179smQw5nuafVfxri5h6edWg3kTS1R7BIR
	XhoOrfjfSmTP03XLL96NLblue7H539q6ILicXOwyUGJuNPxBgCUq+PwG9KUCa8PTGqN9yGia7PslW
	NN1L/e5dvMjg3+1zLvUjVi1sK8m/8rkHVZ4o2B1qfKJXzDfbg7s+kDgIYpaDmRbJuZLWTM+dlJ6Vb
	Wc3LqnxgM42D2leFIcvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfoKn-00000009Pnm-1gZs;
	Tue, 22 Dec 2026 01:06:33 +0000
Received: from canpmsgout12.his.huawei.com ([113.46.200.227])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfoKj-00000009Pmq-0PHk
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 01:06:31 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=e+CMt4oUGd+InbAKkHwkOdAtABSDxJCs6c9bgW4TMr8=;
	b=JCLgCJVtr1d6qrVqlQjSwoy+b+le7kwh4JRGWq1h5zNWt8254JtC37X+mi5GzMx58Hf0irJjm
	MZnT5nW03VqzRiJZDgx1nFgp2qzbPKHM+B8XpRt6rCqZ1kwPW5HnK1I5kl2HCcLgDf+9SVYivaQ
	pIhEGuDxpvrCPfhaAFld1FE=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jtcNT6nJ2znTY3;
	Tue, 22 Dec 2026 09:04:41 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 6AC9440590;
	Tue, 22 Dec 2026 09:06:18 +0800 (CST)
Received: from [10.174.185.4] (10.174.185.4) by kwepemo200009.china.huawei.com
 (7.202.195.26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 09:06:17 +0800
Message-ID: <8d432e38-794f-41a9-92a1-b1342bab50fc@huawei.com>
Date: Tue, 22 Dec 2026 09:06:16 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] mm/memfd: reject seal additions while the mapping
 is frozen
To: Pasha Tatashin <tatashin@kernel.org>
CC: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, <linux-mm@kvack.org>,
	<kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <hewenliang4@huawei.com>
References: <20261219104039.40070-1-longwei27@huawei.com>
 <20261219104039.40070-2-longwei27@huawei.com>
 <179788987842.2593083.361421434837052867.b4-review@b4>
From: Long Wei <longwei27@huawei.com>
In-Reply-To: <179788987842.2593083.361421434837052867.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_170629_755203_5348C861 
X-CRM114-Status: GOOD (  13.79  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the review. I'll use the shortened commit message as suggested=

and add your Reviewed-by tag in v5.

Thanks,
Long Wei

=E5=9C=A8 2026/12/22 5:51, Pasha Tatashin =E5=86=99=E9=81=93:
>> A seal added to a memfd after the memfd was preserved with a
>> liveupdate session is accepted without any error, but the seal is
>> silently gone once the kexec handover is over: the retrieved memfd
>> no longer has it.
>>
>> memfd_luo_preserve() snapshots the file seals into the serialized
>> state, but userspace may keep operating on the memfd until the
>> handover, so the preserve-time snapshot can diverge from the file:
>> seals can be added at any point in the window between preserve()
>> and kexec.  Operations that SHMEM_F_MAPPING_FROZEN already rejects
>> (ftruncate, fallocate, writes past the end of the file) cannot
>> diverge from the snapshot in the first place; the seal set is the
>> one preserved property with a change path still open.
>>
>> Reject the change at the source instead of resampling the seals at
>> freeze time: memfd_add_seals() now fails with -EBUSY whenever the
>> shmem mapping is frozen, i.e. from preserve() until unpreserve(),
>> and after retrieve() until finish().  -EBUSY rather than -EPERM,
>> because the condition is temporary: it goes away once the live
>> update is cancelled or completes, or the session is finished.  The
>> permanent F_SEAL_SEAL rejection comes first, so adding seals to a
>> memfd that already has F_SEAL_SEAL keeps failing with -EPERM while
>> it is preserved.  Seals that are already present stay addable as a
>> no-op: the call only fails when it would add new seal bits,
>> consistent with memfd_add_seals()'s existing idempotency and with
>> shmem_setattr(), which also allows the same-size no-op truncate
>> while the mapping is frozen.
>>
>> In-range content writes are unaffected: the folios are preserved
>> in place, so writes to them still carry over naturally.
>=20
> The commit message is too verbose, I would reduce it down to:
>=20
> memfd_luo_preserve() snapshots file seals at preserve time, so a seal=20
> added afterward is silently lost across kexec. Unlike ftruncate(),=20
> fallocate(), and writes past EOF (already blocked by=20
> SHMEM_F_MAPPING_FROZEN), adding seals is not yet rejected.
>=20
> Add shmem_is_mapping_frozen() and return -EBUSY from memfd_add_seals() =

> when adding new seal bits to a frozen shmem mapping (between preserve=20
> and unpreserve, and between retrieve and finish).
>=20
> otherwise:
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
>=20


