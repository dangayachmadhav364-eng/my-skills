---
name: gemini-embeddings-rag
description: "Build Retrieval-Augmented Generation (RAG) pipelines with Gemini embeddings and File Search. Use when working with gemini-embedding-2, gemini-embedding-001, vector stores, File Search stores, metadata filters, retrieval design, or grounded citations."
---

# gemini-embeddings-rag

Design and build RAG systems using Gemini embedding models and File Search stores.

## When to Use

  - Generating embeddings with `gemini-embedding-2` or `gemini-embedding-001`.
  - Setting up File Search stores, indexing documents, and applying metadata filters.
  - Designing chunking, retrieval, and citation workflows for grounded responses.

## Steps

1.  **Choose the embedding model**: Use `gemini-embedding-2` for the latest multimodal/text embedding capabilities, or `gemini-embedding-001` for standard text embeddings.
2.  **Prepare documents**: Chunk content cleanly with overlap and attach structured metadata fields for filtering.
3.  **Index and store**: Upload documents to a File Search store or store vectors in an external vector database.
4.  **Retrieve with filters**: Query using metadata filters to narrow search scope before semantic ranking.
5.  **Ground and cite**: Pass retrieved chunks into the Gemini model and surface inline citations back to the source documents.

## Gotchas

  - Match the embedding model used at index time with the model used at query time.
  - Use metadata filters to prevent cross-tenant or outdated-document leakage in multi-document stores.
