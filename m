Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E998A606A31D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 21:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JvPnqiWR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3TQkpVs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gdAPA9uEsWoCzi5Tjiq7jDoBwzXHYg2GRN6LUXox3mU=; b=JvPnqiWR7FgsQz
	GTdaLAQBJCq5ByE8LBILImepkDL3PhNx8dnfQNcMCcXyWNEOyfWaR+KTRfO2O7Q8i1zB7o9NgXKLM
	jqURuvtEBeg8jPd5eQ1IMZUSPOYuaByHfQQ8LC/xmGNA2d5bOHRJIjz+rd/TDZeobZzX5FLmEAuHA
	ZD589GbzL3m0NicHozxK/DnGOLxLckVrbTxFmrQHuqR/yaoUSXjs4tVsQ5xPiMkSXFeM3jGis3z4y
	fIRU59HYwIVDZ1tdUdD5B0YwUaxQHcUvS+P5pyiOHeQ63TK8Pjrbdv3NcKlVXce/C/w4QSh2NCrBv
	NXiT//tMInllk/Au1L+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2gi-0000000APks-3IGN;
	Tue, 08 Dec 2026 21:25:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2ga-0000000APkF-19Qc
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 21:25:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6365C62791;
	Tue,  8 Dec 2026 21:25:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B41D1F0092B;
	Tue,  8 Dec 2026 21:25:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765118;
	bh=gdAPA9uEsWoCzi5Tjiq7jDoBwzXHYg2GRN6LUXox3mU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g3TQkpVscPlITOUdprPkUFAPCb96HMLkVB9GFRuGp3ujZusnDXCqOYZYqdfaum/Kw
	 sSG3khxkOMxhRlam4GKsRzVwWgzZLHNlN3RFxoARrwa0fDrZJrbCfYTUzCTRR7osKc
	 nAO0Ydad3yFboDaF2sXVFnI3B5f32sR3I7wTzLzW+8rCSCeOAYQ5WSaTVYwXq83+Oh
	 Pw1JCWCh7hvrP45D8W0b5PAHslTYAuNGKTuKFxzDj5/OAzb9bGX7Pdk+SJdwwlQ78w
	 WqEGFT+5PQS9NxZr9nYijR2eR6TiOvZ9/XWMCQoQ7V6y36zrBqVhtgZwUP3YUF5o73
	 QAr2BDbx9ilbw==
Message-ID: <sashiko-outbox-257505@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 0/3] kho: exclude hugetlb_cma areas from bootmem
 size calculation
To: "Chris Down" <chris@chrisdown.name>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Alexander
 Graf" <graf@amazon.com>, kexec@lists.infradead.org, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Frank van der Linden" <fvdl@google.com>, "Tarun
 Sahu" <tarunsahu@google.com>, "Samiullah Khawaja" <skhawaja@google.com>, "Suseendran
 Bhaskaran" <suseendranb@google.com>, "Changyuan Lyu" <changyuanl@google.com>, kernel-team@meta.com
In-Reply-To: <cover.1796764025.git.chris@chrisdown.name>
References: <cover.1796764025.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:25:16 +0000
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796764025.gi=
t.chris@chrisdown.name

