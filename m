Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19190606A32C
	for <kexec@archiver.kernel.org>; Fri, 18 Dec 2026 05:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O3HunIhg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xnj4yyqg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8sujszDi47e7IpOX/SENd4tjdcaBKLihjT0+N+lVTUI=; b=O3HunIhgwlZd9J
	XM1tJC1hipKAtGJF3YctAdfo0rkLU/I9AhCFBg1JuLxO8mbb+lwXdSBfEXQty433AxVFJgchGVdZ+
	ZdM7aVejE1CqiTTs/raCSdVRKvRKbmRNvqYU3Jx6ZxIjRN38rDG75ZbndCllLNc1GHFO9diy5q4rt
	7eadBIarqSCX1ec9H88iMxDA2Usmtb7c1I13CrAfmonRa5h8QnEAzgUJ2GTx9qpeeUbPG6X1TCvn6
	R9Zu5irYqGaG3v0arYD1S6ppWtusJ9AIN8J70ahcdopVgPcBz4AxkW2SU8jQXs5b+QPLAXStsHkkO
	dXII1tbSQM7xWWl1NNMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQ4o-00000001CUd-3UaE;
	Fri, 18 Dec 2026 05:00:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQ4l-00000001CTF-1uP6
	for kexec@lists.infradead.org;
	Fri, 18 Dec 2026 05:00:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BF8F5611A8;
	Fri, 18 Dec 2026 05:00:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B53681F000D9;
	Fri, 18 Dec 2026 05:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570014;
	bh=8sujszDi47e7IpOX/SENd4tjdcaBKLihjT0+N+lVTUI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xnj4yyqg4zGF7Qov79HRlGONOUn+ypuLC3KPOkpouiBKyCjk6/HdPZK5dvdidDL9u
	 QQVyLEMOLNIHbPAmU/Bs+gxSgKY+AkQKQWNwrLNf0U7WMTivofPjnLTRSk52POpVwF
	 cndu0uuIbSHEONETaq2NnlT3OXkbMgSCSMmKnG08YKlBIwRTO4cWq9VUQ/M9+Ir3/8
	 Ip3IA2aDuMunIYLExWhe1N6bxoChi7sl0FKqzwzetdYkroffAx9A5fF7hSqTzn/nKa
	 ZBqiJlORLBkfDq3MmSBJ+F0IaiXdawGX28L+nHX5+E9W/pZEZtjPhApJetTOVGQjCg
	 15oLGmVmj8EwA==
Message-ID: <sashiko-outbox-276746@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/5] powerpc/kexec: Preserve /cpus node ordering on
 kexec and CPU hotplug
To: "Srikar Dronamraju" <srikar@linux.ibm.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Nicholas Piggin" <npiggin@gmail.com>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Dave Young" <ruirui.yang@linux.dev>, "Hari
 Bathini" <hbathini@linux.ibm.com>, "Sourabh Jain" <sourabhjain@linux.ibm.com>
Cc: "Anushree Mathur" <anushree.mathur@linux.ibm.com>, "Shivang Upadhyay" <shivangu@linux.ibm.com>, "Jinjie
 Ruan" <ruanjinjie@huawei.com>, kexec@lists.infradead.org
In-Reply-To: <20261218044203.685330-7-srikar@linux.ibm.com>
References: <20261218044203.685330-7-srikar@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 05:00:13 +0000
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko has finished reviewing this 5-patch series:

- Patches 4 and 5: no issues found.
- Patch 1 ("crash: Add crash_update_hotplug() helper for arch sp..."): 1
  potential issue (1 Low)
- Patch 2 ("powerpc/kexec: Implement ppc_crash_update_fdt() with..."): 1
  potential issue (1 Low)
- Patch 3 ("powerpc/pseries: Update crash FDT on DLPAR CPU add/r..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1-3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218044203.6853=
30-7-srikar@linux.ibm.com

