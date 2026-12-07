Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A5E606A31C
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 20:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S/HKP2r/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ss+IAIol
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2ZboLJywBrb2OPOj8y24aPIhmxUuiUin5X8QndXHGZ8=; b=S/HKP2r/X11JzmYHnVYBqZBdYE
	Qazs0zwH8uh7K5a7WRs5p8EIDcBB397X8vSG1jy2UM0+zKvsOC2rtXXm43JaEGqqi7P7xxwgFfnZN
	ExOivzwZcyVmZYURJbgvq28YvypUCIkcQ71TkllmNkST83qSJlsFIS9N+wRdv1beqi5oaAUCkB/cl
	EJbNDSSRjeZBBoLJ3SOLgy6UdeCJ0gJDjXgw3ToRhpTCdv+JJevunFHz0T0Ssz0JcdDVqOMPDonur
	X4eslvjWUZver7YxKIR4KKS+qOLZu5reFMcYEL1Qj1bkFkK0UC+Fz+NMD/2LwXd0dejNaixJ8a9ST
	rZSTqIKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafRV-00000007FVQ-1QnJ;
	Mon, 07 Dec 2026 20:36:13 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafRQ-00000007FUZ-2jH0
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 20:36:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4CB1941332;
	Mon,  7 Dec 2026 20:36:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79F261F00936;
	Mon,  7 Dec 2026 20:36:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675768;
	bh=2ZboLJywBrb2OPOj8y24aPIhmxUuiUin5X8QndXHGZ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ss+IAIold9MKdoMuWaG2lAGbz8K+Yn+LCxw7YJD5EApuWYXk6pDvFrjhZRS3JTW/H
	 WK+6yVmVMaSCyp282/utEgquKbsg+5gNBgmWy+9WzGsQew8nvXV2iRSSHE2YObAzip
	 LHkHASQqYrFottFPzjmB4IhEZmFwt8pSL6DSjEQU9ghKsYi4mFPw0DU8O8IGGsrhrt
	 X5CQgUGQb+jQU5OOjdBbYCum2iTpGFD3ZU+lfyNZLDMrkEnDAdHvM2BFqogbEN6f8/
	 JD7KEnodzKfJhBF3IgXF7b9b2BebxtyTLGxdPS5DSreP/gKU44lp/XMmECsUHC8pWM
	 cgOOE6rFtjjTw==
Message-ID: <sashiko-outbox-255036@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/8] s390/kdump: Add crashkernel CMA support
To: "Mikhail Zaslonko" <zaslonko@linux.ibm.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>
Cc: "Ilya Leoshkevich" <iii@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Dave Young" <ruirui.yang@linux.dev>, "Jiri
 Bohac" <jbohac@suse.cz>, "Jonathan Corbet" <corbet@lwn.net>, "Usama Arif" <usama.arif@linux.dev>, linux-s390@vger.kernel.org, kexec@lists.infradead.org
In-Reply-To: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
References: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:36:07 +0000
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
X-Archived-By: <archiver.kernel.org>

Sashiko has finished reviewing this 8-patch series:

- Patches 4, 5, 7, and 8: no issues found.
- Patch 1 ("s390/kdump: Enable crashkernel CMA infrastructure"): 2
  potential issues (2 Low)
- Patch 2 ("s390/kdump: Reserve crashkernel CMA memory"): 1 potential
  issue (1 Medium)
- Patch 3 ("s390/kexec: Pass crashkernel CMA ranges to the kdump..."): 1
  potential issue (1 Low)
- Patch 6 ("s390/kdump: Use crashkernel CMA memory in the kdump..."): 3
  potential issues (2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1-3 and
6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207175424.3406=
224-1-zaslonko@linux.ibm.com

