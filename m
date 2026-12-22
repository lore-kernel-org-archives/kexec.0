Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A25A2606A31A
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 01:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yRJrStOi;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=wuxFkV97
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qm0YxZ4+QPNjqobOuIAOY9e3PKBSe3baRy/FKvD3sNo=; b=yRJrStOi/YuKws
	CYAIgPv9i3NnDzNLNN3i82Ac1lfplq5a/1xqSKFxrz1GLsVG+d6/ov1qBjwtGMyI8a3b/8x4IQ6xS
	kH//DpJzBxIyu3vag8Tj3/zW+WvduWJbr6oLB0RaMiQ63nuK8eBI9hBJ7a8Acf4E7RnifM6sd1Kqc
	xbpPLBc+uvPwuFBohTyH0vLIypqN513JItBDZzhIBJ7+1tvtDowny+wRXAM9REQMd2a6NCi8vtal8
	Fk7yDdt/hficEmq6oglO92+OZG1LfhHx9Q9bC9QWua3o1qxOfpSV14DUHjBQCQTunERvkSmT425MZ
	lbIh80jXCE7rbZ+pd6ww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfoQd-00000009PwV-0FEH;
	Tue, 22 Dec 2026 01:12:35 +0000
Received: from [113.46.200.218] (helo=canpmsgout03.his.huawei.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfoQa-00000009Pvc-0YfN
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 01:12:33 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=qm0YxZ4+QPNjqobOuIAOY9e3PKBSe3baRy/FKvD3sNo=;
	b=wuxFkV97iYZ0rESaEcojUJSJSVLSRpEQ9N2SydZAau/A5MdTnGBC83ZMOgxwmdMuTcNqFeul9
	eXPqJTcTiW4msQNSCqn6sYtAQuEUwQIvZPkLQW9Hiz50GhQBCOrvQzOHpls0pJw4RLOhas17t1O
	jB4RZ71637lKqOiWzqZAFg8=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jtcW363p6zpStF;
	Tue, 22 Dec 2026 09:10:23 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id ADBAA4058C;
	Tue, 22 Dec 2026 09:12:13 +0800 (CST)
Received: from [10.174.185.4] (10.174.185.4) by kwepemo200009.china.huawei.com
 (7.202.195.26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 09:12:12 +0800
Message-ID: <987600b2-e8c4-4a8f-b397-5659b04faa96@huawei.com>
Date: Tue, 22 Dec 2026 09:12:12 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] selftests/liveupdate: verify seals cannot be added
 while preserved
To: Pasha Tatashin <tatashin@kernel.org>
CC: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, <linux-mm@kvack.org>,
	<kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <hewenliang4@huawei.com>
References: <20261219104039.40070-1-longwei27@huawei.com>
 <20261219104039.40070-3-longwei27@huawei.com>
 <179788987842.2593083.8933576121192547386.b4-review@b4>
From: Long Wei <longwei27@huawei.com>
In-Reply-To: <179788987842.2593083.8933576121192547386.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_171232_366093_7AB43708 
X-CRM114-Status: UNSURE (   8.14  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.6 (---)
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



=E5=9C=A8 2026/12/22 5:51, Pasha Tatashin =E5=86=99=E9=81=93:
>> Add a non-kexec case to liveupdate.c.  While a memfd is preserved,
>=20
> Drop the first sentence, it isn't needed in the commit message.
>=20
>> adding a new seal must fail with -EBUSY; re-adding a seal it
>> already has must succeed as a no-op; adding any seal to a memfd
>> that already has F_SEAL_SEAL must fail with -EPERM, which takes
>> precedence over the frozen state.  Sealing must work again after
>> the session is closed and the memfd unpreserved.
>>
>> The test creates its own memfd with MFD_ALLOW_SEALING instead of
>> using the create_and_preserve_memfd() helper, which creates the
>> memfd without it and thus unsealable.
>=20
> Otherwise:
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
>=20

Thanks for the review. I'll drop the first sentence as suggested and add
your Reviewed-by tag in v5.

Thanks,
Long Wei

