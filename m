Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD12606A32E
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 17:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MeR6VndY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVQ8GMTZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LDyknIIPzGmASHhaWPNVq56/G2oLFk2h6jgOKaF+m2w=; b=MeR6VndYqVh68XIdHtO0iLCd5n
	9ObF0XPYx1RwyGFZHM5xE4QeENER1eyclo/k6nfu75r4eOF8hP6+8osRerf/QtUkU/9+QFGE6KI9N
	Cmv+wTS5umJHb569VamsxQV4GowRzdbx5rmD2oRS1sLWHSM1SOPeiaMwKFO64AEv/U1ZPU/I/bpXr
	tVRaCoDDlbt//6DiLKhkUTpEq1DFT7ZcL4FtyS4pFcbj06wuIVv7ksXx0Vpxnj247b+QNJxVSlfdD
	uHmPGZ72Wj5Xw3V13H4+UybURKN6dlLAVPJSCtDlJDZJEG62OmJBz/w3pcXUpOL3fqfCtehprJO14
	fDtQK2wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdA29-00000008PNw-3U1y;
	Mon, 14 Dec 2026 17:40:21 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdA26-00000008PMt-3zrj
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 17:40:20 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-387486ad5abso6839210eec.0
        for <kexec@lists.infradead.org>; Mon, 14 Dec 2026 09:40:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270017; x=1797874817; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LDyknIIPzGmASHhaWPNVq56/G2oLFk2h6jgOKaF+m2w=;
        b=SVQ8GMTZtoTtsgzmoSFcEYlMVWa5bC4ca+LvlQt4uOR6COaQuMNbikHEXmnr++Mtqa
         1SwRMqHND7WWE5astO6TRNC/1/Ux0MhZRXF6x5ZNrBx/q7yfdc5uuGCaTQOJFQSemYUk
         AGzptFx1CPqRl1bZaxvFZbUKdOKeSbOyY/u02NsoHhezb7qLBwo98ctJ851Dq6tJhb7r
         4mfaJ5LWJTZUZzq8SSTx5bpxRYyhgFyJq/61fRNyA/VqhUgS9hgGB2V48lP4j4okDIs4
         zK52eWGrClnKUPRUdVKBe/XrOBkwXgPbHgly628/gN63tCVbt1JQ+tnTcjBTsNF7SESY
         BA3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270017; x=1797874817;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDyknIIPzGmASHhaWPNVq56/G2oLFk2h6jgOKaF+m2w=;
        b=tLkcMt/8mBflmzqLpzR9zawQuIhXCQ99h7rY5LrdYScI3R1cWDm2CHW7G26gNu8Vuv
         SGwx8nHmTYPCzg4PI3byyGDAA/N5Ut0OlAzeAFpkTgWM8mQlveCuwYzFhsY13ue3cyt7
         nNKOmI4KucGpeN2zrt7wkwFL7qtdVV38IwMxRT0YArZUiJvjJSKhbvqIaSKhRoB+DQHy
         MPcTRkeGGl2iv3nZdk0shhhxawBx48Ps5BsEM0qH1tY2rBvD5xr9Sj1y3Pjv8jP4Go7l
         O+fDqU+OwUyGVamdbIFeB7BUJED6APA1hjFBLqw+xiMKZ6gVVS8DQYA00g1syKBxxmTt
         jLwQ==
X-Forwarded-Encrypted: i=1; AL+hErGMNojbqi5Kvl1h/DmWEwWAN1v6XurX+9t+Eo3jZqLHrjh7EpmF8wIEw4NX0CptKP/r8hAcOA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGcmgNNUBC2eSBG9SJE6uEksOyppnB6epRpIa0gsKgH+AQOUiZE
	iS6YJwN2GNdog5VRcnvBHYWP8uYoPHHOqj3F/c5/mirfyTh/75r1xtcO
X-Gm-Gg: AZFdTZcklpDaFuNakhbDx6B5POlq+4z82XJgNYSwPcgKE/Hy8t+3GhsLHqMwBa8GcM+
	dH1dIZJNOhCEEHDS85vd6IHPL7X7Lu1zYjryrReYIO1PhPVTfkFMisnAqShm8Ld1bvihauCteWl
	AZ3Y4qyjiCsU0bjzOLXANUJ6eHRZ3epXapjlzhIiXPGtfo9W0I79JQo+/hvclO48xs6Q+bsMd9i
	sFSn+rfrpfzbXJQ6Vu2GEScfQ+LrxvoP+i0ApFvszimvVhcUELW7RmDWITYH4np7njMZ/z+eqvB
	W/7bx5BKHfww0d5FHo7TULCbvXqdDNkSL7TIHbrKma0P0UTVt4bcBQgKhSTKHyhNB8mfRl+l9fS
	gKTYU6+qeD7fmPM/yikLMEWoHSUdHHSygfufyiGdeZ3n9vHTV0oUtj5j38PGrvboYrV1/cP70B4
	cz0orVlrDGVkd3b7835nhsDp0Y43jv9cU7P/7zL+cLd4lvEACvRlYRat84NeiGVJGYG3a4lVu9M
	g/itW6yMx1UDqnhA/nTMJ5hLjT3YnuVUy1LQWv6disMFnI4M66uaHTf2M5J1zWlQGDXzJGOdO7A
	ODuhG845P5BvhCtaVK3RX43eNHeEvSMIRhCN1hji9DE9TikD06ErVT+51MAZQ5e+7WWI73theZv
	I4C2xK5BnC8Qg4zPfNkUhgSirAlwQrRgpMQ==
X-Received: by 2002:a05:7300:3b28:b0:386:9ba8:2864 with SMTP id 5a478bee46e88-389f5fd6772mr9642163eec.0.1797270017329;
        Mon, 14 Dec 2026 09:40:17 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm26716819eec.20.2026.12.14.09.40.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:40:16 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Frank van der Linden <fvdl@google.com>,
	Jiri Bohac <jbohac@suse.cz>,
	kexec@lists.infradead.org,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [PATCH 0/2] mm/cma, crash: fix wrong reserved CMA size in log messages
Date: Tue, 15 Dec 2026 02:39:00 +0900
Message-ID: <20261214174009.95841-1-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_094018_995928_983987FB 
X-CRM114-Status: UNSURE (   8.69  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

cma_declare_contiguous_nid() and reserve_crashkernel_cma() print the
requested size, but the reserved area is rounded up to
CMA_MIN_ALIGNMENT_BYTES. This series makes them print the size of the
reserved area instead.

Patch 1 fixes the message in cma_declare_contiguous_nid().

Patch 2 fixes the message in reserve_crashkernel_cma().

Sang-Heon Jeon (2):
  mm/cma: fix wrong reserved CMA size in log message
  crash: fix wrong reserved CMA size in log message

 kernel/crash_reserve.c | 2 +-
 mm/cma.c               | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)


base-commit: d0d65ff2e433e741c23715e8359c4a248d432179
-- 
2.53.0


