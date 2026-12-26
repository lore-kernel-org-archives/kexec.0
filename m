Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A42D606A31A
	for <kexec@archiver.kernel.org>; Sat, 26 Dec 2026 01:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZCG95ZyB;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9+WpVuT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9YV99Cl25050v5eI35D67PvrAQpNFr7WWGzC2nsaDWI=; b=ZCG95ZyB1KeMgp
	e4Yv/KrIbw05BEnJpz7oFbQOqwhT+6BWsKWZBe4sL7Bg59x1APU5e4k8u0MBfq0t72PAhP/4uV2BI
	rzKWVDExuRRGNO6rfUONpoDQ4lJbe9isQlkrgKuIoCQOmHAA8wxl+WuHLCcZPhJGUYijGlfQMv30s
	K4AZIwrULSnCpBS+9JduoHC/WvXxcHVNJmqEbWws6QEz/aFw++QszMO6D5m5O3Kb6lbjg57LsY2et
	rk/dr3BW/IcQyLwBD0X6BRNnPYk2qH1JANHlea2n0uAnKi/WLpT2Z2w87iX1za3I1T/OV4wi48Ozw
	f8irTw7huoUnhj/JpynA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhH3d-0000000Guua-14Yn;
	Sat, 26 Dec 2026 01:58:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhH3b-0000000GuuT-470n
	for kexec@lists.infradead.org;
	Sat, 26 Dec 2026 01:58:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 78ABA41979;
	Sat, 26 Dec 2026 01:58:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FAB51F000DA;
	Sat, 26 Dec 2026 01:58:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798250330;
	bh=9YV99Cl25050v5eI35D67PvrAQpNFr7WWGzC2nsaDWI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d9+WpVuTLTiBtAFOmcS6KhKdAjGHxkDnDvxVlnDbkKji8GZvrbhQsoSCmPJCqKWb6
	 z0N1NKC+YdsXQIM2iIcP+ftAP6t772ZqMH8j7iew8n3G/bjlnOOd6c9WSu0eAQTL44
	 VkJWT+CWAhWMPYNyzHDmuVenGLbiKknpaUXWMHEnb3pnv3qfABwWe4XDr5V+K5A9E5
	 PyQvlfBlI4IeNExNl6oKApBPbKMjbP2rB3A85FZ10h+2XDgaL6uExGRFDAhnsxbUB4
	 bwo2UzRduooi2UwhXUM17cUvw1FViIZbEErRaM003U8ntsO2Ht+e3kXuUJB5NF1s94
	 L28yzjnUSaosg==
Message-ID: <sashiko-outbox-288598@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/5] powerpc/kexec: Preserve /cpus node ordering on
 kexec and CPU hotplug
To: "Srikar Dronamraju" <srikar@linux.ibm.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Nicholas Piggin" <npiggin@gmail.com>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>,
 =?utf-8?b?Uml0ZXNoIEhhcmphbmkgKElCTSk=?= <ritesh.list@gmail.com>, "Shrikanth
 Hegde" <sshegde@linux.ibm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Baoquan
 He" <baoquan.he@linux.dev>, "Mike Rapoport" <rppt@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Sourabh
 Jain" <sourabhjain@linux.ibm.com>, "Hari Bathini" <hbathini@linux.ibm.com>
Cc: "Anushree Mathur" <anushree.mathur@linux.ibm.com>, "Shivang Upadhyay" <shivangu@linux.ibm.com>, "Jinjie
 Ruan" <ruanjinjie@huawei.com>, kexec@lists.infradead.org
In-Reply-To: <20261226014100.240260-7-srikar@linux.ibm.com>
References: <20261226014100.240260-7-srikar@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 01:58:49 +0000
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko has finished reviewing this 5-patch series:

- Patches 1-3 and 5: no issues found.
- Patch 4 ("powerpc/crash: Remove obsolete update_crash_fdt()"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226014100.2402=
60-7-srikar@linux.ibm.com

