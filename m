Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DE5606A31F
	for <kexec@archiver.kernel.org>; Tue, 29 Dec 2026 01:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZtxlhwIR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MY9cjoxd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VWOURjmOMf7bxAVylbbxjEsBwtYk9cyEn8tAqYgOlmc=; b=ZtxlhwIRV8RmQE
	j2SeVBpUsCSqT7QchE0tavF1wyh4wvysYEGHjdS/htPLxvUTnT87paIIjUzWLk33Fr2sjbjCHt6H0
	oEW3LnSQR6D1S06yYFKsKeGCG/Ykr+vnZDxPGTYPYX0bEBnSWNr/HUA8vsj6h/9LeO3pstOpSpT+o
	G6jXqR1sl+BXam9GDN7hvln2p5CYM/rJFwE54O4NAcjQu64NES/PH9jQL7VT0ER5XFdq3MLKz4nr7
	7rWPEvZ1qksJTzSaagz3RYYe+FEtBmdE6h9xDh+Yip2D7+m0KEQ6vuExTPtQyfrviq/nxWco0fxhF
	mkHW9guB6MA3zxQlTkjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiMOd-00000003Hy5-2kuQ;
	Tue, 29 Dec 2026 01:53:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiMOb-00000003Hxw-3jTv
	for kexec@lists.infradead.org;
	Tue, 29 Dec 2026 01:53:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F371760107;
	Tue, 29 Dec 2026 01:53:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E287A1F000D9;
	Tue, 29 Dec 2026 01:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798509180;
	bh=VWOURjmOMf7bxAVylbbxjEsBwtYk9cyEn8tAqYgOlmc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MY9cjoxdhnQKZWPnTAGYKK2V2H/i1M6GSboMrERhZy41MXwUsXo+mDU8lfMInTpOS
	 pvZKKHqcUj9LSgD4rtoxwm/3ZS/vHnIin6ypUpN2lkUGRZLCINT8tOsuiKq1R2t2ht
	 rSVmRqCwSUxC9JtaU9HUVgEZPGzC0aTkdTblE1TmbjaIhvgmdg5GBtoN5JCxSBNhjd
	 tBuYytqJe2qViyjOwmxqsnplvKg/k28SwihLUXkR6z4BqBE6yJC3+59rjVChkStH6p
	 pt5GhSBPk2s6aJ22vwc3grsyvtOobH6PBrcBGqM9dR70CcPHPaQ5NI6VP7R8UlV25P
	 DoTeLudujsofQ==
Message-ID: <sashiko-outbox-291066@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/19] x86, sched, mm: Speed up CPU hotplug on large
 systems
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, artem.bityutskiy@linux.intel.com, bp@alien8.de, dave.hansen@linux.intel.com, david@kernel.org, dmatlack@google.com, graf@amazon.com, juri.lelli@redhat.com, kexec@lists.infradead.org, liveupdate@lists.linux.dev, luto@kernel.org, mingo@redhat.com, pbonzini@redhat.com, peterz@infradead.org, pratyush@kernel.org, rafael@kernel.org, seanjc@google.com, ssengar@linux.microsoft.com, tglx@kernel.org, tim.c.chen@linux.intel.com, tony.luck@intel.com, vincent.guittot@linaro.org, vinicius.gomes@intel.com
Cc: bsegall@google.com, dietmar.eggemann@arm.com, eddie.dong@intel.com, hpa@zytor.com, kprateek.nayak@amd.com, lenb@kernel.org, liam@infradead.org, mgorman@suse.de, mhocko@suse.com, mtosatti@redhat.com, riel@surriel.com, rostedt@goodmis.org, rppt@kernel.org, sheng@linux.intel.com, vbabka@kernel.org, vschneid@redhat.com
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 01:52:58 +0000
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko has reviewed this 19-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229013019.4014=
719-1-tatashin@kernel.org

