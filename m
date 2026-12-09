Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B622606A33B
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 09:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J3Dqh1ID;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frjNwoWR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7Ht/UVfqlRzyUW8MMsOBl+cPTvwdjEZNgXtF7nePsps=; b=J3Dqh1IDSTZ4lI
	zagXd79dn3sv6chjMSyEwRjhOPlyB+Ehn8a789muWEZ4c+/caXYUiYbvupZaXONPQlJbFtBINUmyt
	KBV7eIM8+a01/v8vm5nbt17iyXinuo4JTfe3Pi5IPVXuolqR2rpIT0kPTzew/LIJ7jqtUKZkgLNdz
	pDPRWssRNdtFU3AOM67UD+nmfL/Swk1/lY7RJd46e+7hEOwVGlC9wW3Wp4eKm5HxoIQHvVaCA77Kj
	m6COn+YUfvt96+vB+Ufw/jneAlKzGZCfJqcqktugeZ2NTirpc7IrmtRBrpyfNADUiZ1lFP9E4Q8NO
	DPZsRaoctiUZZBZUdn8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEKZ-0000000BSmT-3ydg;
	Wed, 09 Dec 2026 09:51:23 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEJu-0000000BSgq-3yJS
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 09:50:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 41856621A2;
	Wed,  9 Dec 2026 09:50:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AB5A1F00A12;
	Wed,  9 Dec 2026 09:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809842;
	bh=7Ht/UVfqlRzyUW8MMsOBl+cPTvwdjEZNgXtF7nePsps=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=frjNwoWRz16e/dcPnOtBKDYlVqTTmJ8H+EZtCyt7fZ1APwMmimjv/u+tITc41M38i
	 kwGfv2HX269pPwDojNsEt+jBTm2hLEaenY3DlLDA9CaAMtFLkxvp7BXh8Rlc3Vjnts
	 WK+0xXGMs/zTWzPgPqK3lH4SpOEFClDc3ehTsKR65oFjkBF3Jua1dsKvOylPu7QYag
	 mkhmKXTrVT2oyqBp1XEmHN75k5SeP5eHL1TOwByTzIle6nx9uInQfJBhdR7l14NRLh
	 hJJ274NFm5HYRCiXJWJwooEik7Wswj4/WDidzaWAlDsnPvPkaPq3s3yaYTZGsjKUe0
	 Xib7orH6XA1zw==
Message-ID: <sashiko-outbox-258445@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/5] powerpc/kexec: Preserve /cpus node ordering on
 kexec and CPU hotplug
To: "Srikar Dronamraju" <srikar@linux.ibm.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Nicholas Piggin" <npiggin@gmail.com>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Dave Young" <ruirui.yang@linux.dev>, "Hari
 Bathini" <hbathini@linux.ibm.com>, "Sourabh Jain" <sourabhjain@linux.ibm.com>
Cc: "Chris Down" <chris@chrisdown.name>, kexec@lists.infradead.org
In-Reply-To: <20261209092837.707973-7-srikar@linux.ibm.com>
References: <20261209092837.707973-7-srikar@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:50:41 +0000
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

- Patches 2 and 5: no issues found.
- Patch 1 ("crash: Add crash_update_fdt() helper for architectur..."): 3
  potential issues (2 High, 1 Low)
- Patch 3 ("powerpc/pseries: Update crash FDT on DLPAR CPU add/r..."): 1
  potential issue (1 High)
- Patch 4 ("powerpc/crash: Remove obsolete update_crash_fdt()"): 1
  potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 1, 3, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209092837.7079=
73-7-srikar@linux.ibm.com

