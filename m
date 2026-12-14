Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1A4606A329
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 04:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WcRMF637;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxjy0HPF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x4Vk67+Y9dQNOAmox3mnKZMzOSxZ+YqMNPRHMkIJ9iE=; b=WcRMF637VCiD5+
	TIL1wA9rbwLRr92kCApH4xj8+5jhJ76hx0znhLf/NaJYPkRZBYcwdLxOSA1OrE1itiQnJ0gT+HunH
	iCu1OxlJJyySWCv10Uxq3Rh17O2Rr3rczkpJX+/ts95E97FNrmRXdfsvYEXBH+JiLL8lOBcIOgGVd
	s8zWSO1Zw3Cm1sier7Asj2nEZ15vLtwfz+l5Mj9czMS3Jta1m3IguBsqAZUT10mQlObMyfOd51+F5
	/2CQ8PqONsY8PO7J8vcUR5WlzjqOzDkovLd6G1mcfFJ/OICQwIWrWR05jsCBWa5Mag0AF9f3poK6f
	aGAb/CI9ERpgGkGr+rOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxl2-00000006CkN-2dpR;
	Mon, 14 Dec 2026 04:33:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxl1-00000006Cjn-1uAz
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 04:33:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D230B44D5C;
	Mon, 14 Dec 2026 04:33:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 197451F0156D;
	Mon, 14 Dec 2026 04:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797222830;
	bh=x4Vk67+Y9dQNOAmox3mnKZMzOSxZ+YqMNPRHMkIJ9iE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jxjy0HPF7N6id38HJi0+/Sjvb2KDvyh34hqokhZFviasROIoW68ZB63pXLYkt4QmU
	 CguMR5DJQJYlNjT6lKK9WcraTsY/OPr8WysHJMzG0X6vOoEdCAOKuqeFm0Vfdvz/EJ
	 bKJUKRROjuGToJoagzHMF894mruOumI/D0Us6wDouoIKtvpSQg83p8WmkyH64Ru6k9
	 ofzvPHiJ3qIr8g+XxAmuaTOlaIRB4+uUtQhtkCj0CwuJ5aR96LlKV1ZWPZlVNjbu1q
	 Q6ICvplXsHsw9wNLPkpL7W1Pj2RHGeCsWj4huCJTKbshUYl78uTOtHzOeBiRcLCOk4
	 7HDtsRtu2+1fA==
Message-ID: <sashiko-outbox-267802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/5] powerpc/kexec: Preserve /cpus node ordering on
 kexec and CPU hotplug
To: "Srikar Dronamraju" <srikar@linux.ibm.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Nicholas Piggin" <npiggin@gmail.com>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Dave Young" <ruirui.yang@linux.dev>, "Hari
 Bathini" <hbathini@linux.ibm.com>, "Sourabh Jain" <sourabhjain@linux.ibm.com>
Cc: "Chris Down" <chris@chrisdown.name>, kexec@lists.infradead.org
In-Reply-To: <20261214042153.1520534-7-srikar@linux.ibm.com>
References: <20261214042153.1520534-7-srikar@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 04:33:49 +0000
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko has finished reviewing this 5-patch series:

- Patches 1 and 5: no issues found.
- Patch 2 ("powerpc/kexec: Implement ppc_crash_update_fdt() with..."): 1
  potential issue (1 Low)
- Patch 3 ("powerpc/pseries: Update crash FDT on DLPAR CPU add/r..."): 1
  potential issue (1 Low)
- Patch 4 ("powerpc/crash: Remove obsolete update_crash_fdt()"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 2-4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214042153.1520=
534-7-srikar@linux.ibm.com

